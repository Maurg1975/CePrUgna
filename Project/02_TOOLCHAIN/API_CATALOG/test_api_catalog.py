#!/usr/bin/env python3
import contextlib
import io
from pathlib import Path
import tempfile
import unittest
import zipfile
from api_catalog import (CatalogError, build_data, browser_html, markdown, parse_signature,
                         project_info, source_functions, _scan_blobs, find_library, main)

def locate_suite():
    path=Path(__file__).resolve()
    for base in [path.parent,*path.parents]:
        if (base/'09_LIBRARIES').is_dir():
            return base
        match=base/'CePrUgna_Development_Suite_v2.5.13_STABLE_CLEAN_SLIM.zip'
        if not match.exists(): match=base/'CePrUgna_Development_Suite_v2.5.12_STABLE_CLEAN_SLIM.zip'
        if match.is_file():
            return match
    return None
SUITE=locate_suite()
SAMPLE='''LIBRARY SAMPLE
VERSION 1 2 3
PUBLIC READ READ_INTERNAL
PUBLIC OPEN
'''.encode()
SOURCE='''DEFINE READ_INTERNAL U16 ID U32 COUNT U16
 RETURN 0
END
DEFINE OPEN SIGNATURE RETURNS U32 PARAMS NAME STR
 RETURN 0
END
DEFINE PRIVATE U16
 RETURN 0
END
'''.encode()

class UnitTests(unittest.TestCase):
    def test_minimal_project(self):
        obj=project_info(SAMPLE,'SAMPLE.project')
        self.assertEqual(obj['namespace'],'SAMPLE')
        self.assertEqual(len(obj['publics']),2)
    def test_module_format_cpm6(self):
        project=b'MODULE EDITOR\nFORMAT CPM6\nVERSION 0 4 1\nCOMMAND EDIT EDIT_NAMED\n'
        obj=project_info(project,'EDITOR.project')
        self.assertEqual(obj['kind'],'MODULE')
        self.assertEqual(obj['format'],'CPM6')
        self.assertEqual(project_info(SAMPLE,'SAMPLE.project')['format'],'CPM5')
    def test_format_bad_value_rejected(self):
        with self.assertRaisesRegex(CatalogError,'FORMAT CPM5 or FORMAT CPM6'):
            project_info(b'MODULE M\nFORMAT CPM7\nVERSION 0 1 0\nCOMMAND RUN RUN\n','format.project')
    def test_format_duplicate_rejected(self):
        with self.assertRaisesRegex(CatalogError,'FORMAT CPM5 or FORMAT CPM6'):
            project_info(b'MODULE M\nFORMAT CPM5\nFORMAT CPM6\nVERSION 0 1 0\nCOMMAND RUN RUN\n','format.project')
    def test_format_library_cpm6_rejected(self):
        with self.assertRaisesRegex(CatalogError,'FORMAT CPM6 applies only to MODULE'):
            project_info(SAMPLE+b'FORMAT CPM6\n','library.project')
    def test_suffixed_library_project_uses_shared_source(self):
        rec={'09_LIBRARIES/SAMPLE_v1.2.3_STABLE/SAMPLE_LIB.project':SAMPLE,
             '09_LIBRARIES/SAMPLE_v1.2.3_STABLE/SAMPLE.cepr':SOURCE}
        libs=_scan_blobs(rec,'test')
        self.assertEqual(libs[0]['source'],'09_LIBRARIES/SAMPLE_v1.2.3_STABLE/SAMPLE.cepr')
        self.assertEqual(len(libs[0]['exports']),2)
    def test_suffixed_library_project_requires_source(self):
        rec={'09_LIBRARIES/SAMPLE_v1.2.3_STABLE/SAMPLE_LIB.project':SAMPLE}
        with self.assertRaisesRegex(CatalogError,'missing corresponding'):
            _scan_blobs(rec,'test')
    def test_signatures(self):
        self.assertEqual(parse_signature(['X','U16','ID','U32'],'x.cepr',1)[1],'U16')
        self.assertEqual(parse_signature(['X','SIGNATURE','RETURNS','STR','PARAMS','B','BYTE'],'x.cepr',1)[1],'STR')
        self.assertEqual(parse_signature(['X','A','S16'],'x.cepr',1)[1],'VOID')
    def test_alias_and_exclusion(self):
        rec={'09_LIBRARIES/SAMPLE_v1.2.3_RC1/SAMPLE.project':SAMPLE,'09_LIBRARIES/SAMPLE_v1.2.3_RC1/SAMPLE.cepr':SOURCE}
        result=_scan_blobs(rec,'test')
        self.assertEqual(len(result[0]['exports']),2)
        self.assertEqual(result[0]['private_function_count'],1)
        self.assertIn('ID U32 COUNT U16',result[0]['exports'][0]['signature'])
        self.assertEqual(result[0]['exports'][0]['function'],'READ_INTERNAL')
    def test_missing_public_target_rejected(self):
        rec={'09_LIBRARIES/SAMPLE_v1.2.3_RC1/SAMPLE.project':SAMPLE,'09_LIBRARIES/SAMPLE_v1.2.3_RC1/SAMPLE.cepr':b'DEFINE READ_INTERNAL\n RETURN\nEND\n'}
        with self.assertRaisesRegex(CatalogError,'missing DEFINE OPEN'):
            _scan_blobs(rec,'test')
    def test_duplicate_public_rejected(self):
        with self.assertRaisesRegex(CatalogError,'duplicate PUBLIC'):
            project_info(SAMPLE+b'PUBLIC OPEN\n','dupe.project')
    def test_duplicate_use_rejected(self):
        with self.assertRaisesRegex(CatalogError,'duplicate USE'):
            project_info(SAMPLE+b'USE TIMER 0\nUSE TIMER 1\n','dupe.project')
    def test_self_import_rejected(self):
        with self.assertRaisesRegex(CatalogError,'imports itself'):
            project_info(SAMPLE+b'USE SAMPLE 1\n','self.project')
    def test_duplicate_define_rejected(self):
        with self.assertRaisesRegex(CatalogError,'duplicate function'):
            source_functions(b'DEFINE X\nEND\nDEFINE X\nEND','duplicate.cepr')
    def test_bad_param_rejected(self):
        with self.assertRaisesRegex(CatalogError,'malformed parameters'):
            parse_signature(['X','U16','Y'],'bad.cepr',5)
    def test_bad_param_type_rejected(self):
        with self.assertRaisesRegex(CatalogError,'unsupported parameter type'):
            parse_signature(['X','NAME','UNREAL'],'bad.cepr',6)
    def test_duplicate_library_version_rejected(self):
        rec={}
        for k in ('FIRST','SECOND'):
            prefix=f'09_LIBRARIES/{k}_v1.2.3_STABLE'
            rec[f'{prefix}/{k}.project']=SAMPLE
            rec[f'{prefix}/{k}.cepr']=SOURCE
        with self.assertRaisesRegex(CatalogError,'multiple definitions'):
            _scan_blobs(rec,'test')
    def test_folder_version_mismatch(self):
        rec={'09_LIBRARIES/SAMPLE_v9.2.3_STABLE/SAMPLE.project':SAMPLE,'09_LIBRARIES/SAMPLE_v9.2.3_STABLE/SAMPLE.cepr':SOURCE}
        with self.assertRaisesRegex(CatalogError,'conflicts'):
            _scan_blobs(rec,'test')
    def test_missing_source_rejected(self):
        with self.assertRaisesRegex(CatalogError,'missing corresponding'):
            _scan_blobs({'09_LIBRARIES/SAMPLE_v1.2.3_RC1/SAMPLE.project':SAMPLE},'test')
    def test_no_declared_lib_rejected(self):
        with self.assertRaisesRegex(CatalogError,'No LIBRARY'):
            _scan_blobs({},'test')
    def test_output_escapes(self):
        rec={'09_LIBRARIES/SAMPLE_v1.2.3_RC1/SAMPLE.project':SAMPLE,'09_LIBRARIES/SAMPLE_v1.2.3_RC1/SAMPLE.cepr':SOURCE}
        libs=_scan_blobs(rec,'test')
        data={'source_suite':'s.zip','summary':{'namespaces':1,'library_versions':1,'public_operations_versions':2},'libraries':libs}
        self.assertIn('<!doctype html>',browser_html(data))
        self.assertIn('SAMPLE READ',markdown(data))
        self.assertNotIn('SAMPLE PRIVATE',markdown(data))

class IntegrationTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        if SUITE is None or not SUITE.exists():
            raise unittest.SkipTest('Real Development Suite unavailable; set up acceptance with suite alongside test folder parent')
        cls.data=build_data(SUITE)
    def test_real_counts(self):
        self.assertEqual(self.data['summary']['namespaces'],26)
        self.assertEqual(self.data['summary']['library_versions'],37)
        self.assertEqual(self.data['summary']['public_operations_versions'],697)
    def test_file_selects_latest(self):
        lib=find_library(self.data,'FILE')
        self.assertEqual(lib['version'],'0.6.1')
        self.assertEqual(len(lib['exports']),77)
        with self.assertRaises(CatalogError):
            find_library(self.data,'FILE@0.2.0')
    def test_editor_and_rsave(self):
        for name,version,entries in [
            ('BUILD','0.4.0',{'ATTACH','PROJECT','MODE','OUTPUT','COMPILE','LAST_KIND','QUEUE_LOAD'}),
            ('RESOURCESAVE','0.2.0',{'BEGIN_SAVE','APPEND','FINISH','ABORT_SAVE','SAVE','SAVE_AS'}),
            ('EDITOR','0.10.0',{'OPEN_RESOURCE','NEW_TYPED','LAST_ID','LAST_STATUS'}),
            ('RESOURCESELECT','0.14.0',{'CHOOSE_NAV','PICK_HOST','ID_HOST','RESUME','REFRESH'}),
            ('RESOURCEINFO','0.1.1',{'SHOW','RESUME','RELOAD','SECTION'}),
            ('FORM','0.2.0',{'LIST','FIELD','BEGIN_UI','STEP','PAINT','CLOSE'}),
            ('ACTIONMENU','0.1.0',{'ITEM','STEP','CLOSE'}),
            ('LISTVIEW','0.1.0',{'COLUMN','PAGE','SELECT_ID'}),
            ('DIALOG','0.1.0',{'PARAGRAPH','STEP','RESULT'}),
            ('TERMINAL','0.1.1',{'QUERY_UI','POLL_UI'}),
            ('FILE','0.6.1',{'SAVE_CATALOG','SAVE_LINK'})]:
            lib=find_library(self.data,name)
            self.assertEqual(lib['version'],version)
            self.assertLessEqual(entries,{x['operation'] for x in lib['exports']})
        self.assertEqual(find_library(self.data,'EDITOR@0.9.0')['version'],'0.9.0')
        self.assertEqual(find_library(self.data,'RESOURCESELECT@0.13.1')['version'],'0.13.1')
    def test_real_export_rename(self):
        lib=find_library(self.data,'FILE')
        item=next(x for x in lib['exports'] if x['operation']=='DELETE')
        self.assertEqual(item['function'],'DELETEFILE')
    def test_command_build(self):
        with tempfile.TemporaryDirectory() as tmp:
            with contextlib.redirect_stdout(io.StringIO()):
                result=main(['build','--suite',str(SUITE),'--output',tmp])
            self.assertEqual(result,0)
            self.assertTrue((Path(tmp)/'API_CATALOG.html').exists())
            self.assertEqual(len((Path(tmp)/'API_CATALOG.json').read_text()),len((Path(tmp)/'API_CATALOG.json').read_text(encoding='utf-8')))
    def test_command_show(self):
        buf=io.StringIO()
        with contextlib.redirect_stdout(buf):
            self.assertEqual(main(['show','FILE','META_GET','--suite',str(SUITE)]),0)
        self.assertIn('FILE META_GET',buf.getvalue())
    def test_extracted_directory(self):
        with tempfile.TemporaryDirectory() as tmp:
            if SUITE.is_dir():
                for source in (SUITE/'09_LIBRARIES').rglob('*'):
                    if source.is_file() and source.suffix in ('.project','.cepr'):
                        dest=Path(tmp)/source.relative_to(SUITE)
                        dest.parent.mkdir(parents=True,exist_ok=True)
                        dest.write_bytes(source.read_bytes())
            else:
                with zipfile.ZipFile(SUITE) as z:
                    for name in z.namelist():
                        if '/09_LIBRARIES/' in name and name.endswith(('.project','.cepr')):
                            rel=name[name.index('09_LIBRARIES/'):]
                            out=Path(tmp)/rel
                            out.parent.mkdir(parents=True,exist_ok=True)
                            out.write_bytes(z.read(name))
            src=build_data(tmp)
            self.assertEqual(src['summary'],self.data['summary'])

if __name__=='__main__':
    unittest.main(verbosity=2)
