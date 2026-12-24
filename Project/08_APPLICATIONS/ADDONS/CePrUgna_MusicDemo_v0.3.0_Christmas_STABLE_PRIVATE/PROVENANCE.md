# Provenance — RC4 private score reconstruction

Johann Sebastian Bach (1685–1750), BWV 147, chorales 6 and 10. Digital transcription by Vladimír Váša (2018), IMSLP #563034. Source explicitly licensed CC BY 4.0 International: https://creativecommons.org/licenses/by/4.0/ . Source: https://imslp.org/wiki/Special:ImagefromIndex/563034 . The author identifies corrections to Bach’s manuscript on page 1. The original source PDF is included unmodified. SHA-256: 94461451aae248a6872bbe1ef9b6af887f64ebb9c0d4fe3680c72ba11120b865.

Changes: extracted notehead, rest and dot positions from score pages 3–12; converted pitches into MIDI candidates; reconstructed rhythm of 71 measures for eight parts; drafted a four-voice selection from the original instrumental/vocal parts at a chosen tempo of 72 beats/minute. The continuo pedal is joined over bars 60–63; other ties, accidentals and articulation require editorial review. No original sound recording or AmigaBASIC score or tables imported. The extracted data and MIDI adaptation are provided under CC BY 4.0 with the above attribution. This does not prescribe a license for CePrUgna software. Private engineering checkpoint, not a legal opinion or public release.

Source integrity correction: the PDF copy in the mounted RC3 directory had a different SHA-256 from the uploaded original. Re-extraction from both copies produced identical measure candidate data. RC4 includes the exact uploaded original; its SHA-256 is checked by verify_rc4.py. All musical data was regenerated from that copy.

## RC5 update
The actual PDF embedded in the incoming RC4 ZIP had SHA-256 `6260a1adbfe1e07bba1a73fcf2e76d252455589d9e1a461e2c4e20bae77d1e1c`, not the original upload hash documented above. RC5 restores the exact original upload and reruns the extraction, reconstruction and rhythm checks. The new packed score, metadata and waves are generated exclusively from that reconstruction and mathematical wave generator. The CePr application runtime template and JS receiver are derived from CePrUgna Unified 3.0.0; compiler 0.17.7 STABLE and SDK 0.5.0 EVENTS RC1 are copied unchanged from its WEB/CORE. Their general copyright and provenance review is still pending. No legacy score data, waveform tables or legacy executable are included. This package is private and not legal clearance.

## RC6 update
The RC5 application still contained a comment explicitly identifying the legacy visual algorithm. RC6 removes that routine and its state variables and replaces it with a newly authored generic playback progress indicator driven by native timer ticks. No legacy visual algorithm is required by the new module. The score and waves are unchanged. VM, firmware, OS and receiver helper copies under `virtual/` are taken from the private Unified 3.0.0 for testing; redistribution rights for the software remain subject to review. The RC6 build and tests do not establish legal clearance or editorial correctness.

## RC7 update
Exact RC6 executable and runtime unchanged. Accidental association audit and numerical reference audio generated solely from the CC BY 4.0 Vasa-derived payload. Reference MP3 attribution: Johann Sebastian Bach, BWV 147, chorales 6/10, transcription by Vladimír Váša (2018), IMSLP #563034, https://imslp.org/wiki/Special:ImagefromIndex/563034, CC BY 4.0 https://creativecommons.org/licenses/by/4.0/ . Changes: four-voice reduction, tempo selection, synthetic timbres and digital reference render. Source PDF unchanged. The exact-payload exclusion test is not a legal review; existing CePr runtime/compiler/VM provenance remains pending.

## RC8 update
Source PDF unchanged. Geometry-based tie candidate extraction and visually verified continuo page-break tie applied to the independent four-voice adaptation. Longest note 10.833 s; multivoice receiver ceiling adjusted to 12 s, legacy BATCH32 unchanged. The new executable and both reference MP3s use only the CC BY 4.0 Vasa-derived musical data and independently generated waveforms. The browser reference is a segmented native Chromium OfflineAudioContext render, not live CPU/browser playback. Both renderings: Johann Sebastian Bach, BWV 147, chorales 6/10, transcription by Vladimír Váša (2018), IMSLP #563034, https://imslp.org/wiki/Special:ImagefromIndex/563034, CC BY 4.0 https://creativecommons.org/licenses/by/4.0/ . Changes: digital extraction, four-voice reduction, joined value ties, chosen tempo 72 BPM, synthetic timbres and reference rendering. Existing software rights and musicological review remain open.

## RC10 update
Same four-voice score events and source PDF as RC8, no legacy score used. Original harmonic coefficient profiles chosen independently; 66 BPM selected to remain within existing 12 s ceiling. New program-level voice volume and envelope parameters, corrected progress clamp. Native offline audio and numerical previews generated from the Vasa-derived score. No change to receiver or architecture. Legal and subjective review pending.

## RC11 update
The input is the unchanged RC10 four-voice score (four_voice_events_rc10.json), derived from the exact Vasa CC BY 4.0 PDF. Following the user's approval of diagnostic variant B, arrange_rc11.py extends its independently specified rhythmic rule to the entire piece: adjacent violin-II dotted eighth + sixteenth within the same beat become one quarter at the first note's pitch. 179 pairs transformed; the other three musical tracks remain exactly unchanged. Four timbres, volume, envelopes, 66 BPM and software runtime from RC10 D are unchanged. No historical AmigaBASIC musical sequence was consulted in this transformation. Changes to Vasa-derived musical data are licensed CC BY 4.0 with attribution. The structural/interval tests, compiled module, simulated-clock CPU tests and offline reference audio do not establish legal clearance, live performance or editorial correctness. The user approved a pilot excerpt, not the full RC11 arrangement. Existing software rights remain open.


## RC12 update
User approved the complete RC11 sound and requested a slightly slower solemn tempo. All score events and non-tempo synthesis parameters verified equal to RC11. Tempo-only variant 62 BPM; receiver multivoice ceiling 15 s, legacy unchanged. Numerical reference rendering completed; full native WebAudio interrupted by timeout. CC BY 4.0 attribution retained. No legal clearance implied.

## Christmas candidate — selected 62 BPM
User approved RC11 full arrangement and RC12 62 BPM listening preview. The selected RC12 executable, numerical preview, packed score and waveform data are unchanged. Rebuilt executable reproduced the selected SHA-256. Full 17-segment native Chromium offline render and simulated-clock CPU tests repeated successfully. Browser live UI test blocked by ERR_BLOCKED_BY_ADMINISTRATOR before loading localhost; no live PASS or legal clearance. Private browser copy generated from original Unified with only the MusicDemo payload, rolling receiver and generated catalog/cache metadata replaced. No license for existing CePr software inferred.

## Vector RC2
Original line geometry and falling snow authored for CePrUgna; no external graphical assets. Same RC14 score, waveforms, audio runtime and approved MP3; source attribution unchanged. No general legal clearance.

## Vector RC3
Original rear-view figures and flat-roofed village line geometry. No external graphical assets. Historical inspiration only: https://www.posenlibrary.com/guide/architecture-ancient-jewish-houses-and-palaces and https://nazarethvillage.com/about/research-and-archaeology/the-houses/roofs/ . RC14 music and attribution unchanged. No general legal clearance.

## Vector RC4 — Geometric Star
The RC3 nativity is set aside. New mathematical line geometry authored for CePrUgna following the user's request for a central four-point technical star and their reference photograph of a school geometric exercise. The photograph is not embedded or redistributed. The construction uses complementary linear distances along perpendicular rays, with independently chosen integer scale, warm palette, build sequence and triangular pulse. No legacy Amiga code, scene coordinates or external graphic asset is imported. This is a geometric homage, not a legal determination. The approved RC14 musical payload, waveforms and receiver are unchanged. The source PDF and historical extraction tools described above are not bundled in this vector-only checkpoint; see the earlier score packages for those materials. General software rights and legal review remain open.

## Vector RC5 — faster build
Derived only from Vector RC4: scene timer 240 ms instead of 720 ms; axes extend from centre in step with the strands and are emitted after them. All approved audio inputs and RC14 receiver verified unchanged. CPU simulated-clock full and ESC tests pass; live client and hardware pending. No new external material or legal clearance.

## Vector RC6 — continuous pulse
User observed premature visual freeze in RC5. Removed the final forced constant GLOW. No other visual changes except banner. All approved audio inputs and rolling receiver unchanged. Simulated-clock CPU full and ESC tests pass. No RC6 live or legal clearance.

## Vector RC7 — Star of Bethlehem
Derived from Vector RC6, fixed physical aspect ratio approximately 1.25 at 640x480 and an original integer RGB brightness wave across strand groups. No external graphics or legacy code introduced. RC14 packed score, metadata, wave tables and rolling receiver verified byte-identical; simulated-clock CPU tests full and ESC passed. No live browser or hardware test and no legal clearance.

## Vector RC8 — symmetric growth
Only the opening geometry and banner changed from Vector RC7. A common integer scale grows both axes and symmetric strand pairs around the centre; no external material. The final 855 captured scenes and all 869 timestamps match RC7 exactly. Approved musical bytes and RC14 receiver unchanged. Simulated-clock CPU full/ESC tests pass. No live browser or hardware test, no legal clearance.

## Vector RC9 — aspect correction
RC8 used fixed normalized coordinates calibrated for 4:3. RC9 requests existing VECTOR CAPABILITIES before audio SYNC and fits the reference geometry into the declared aspect ratio using integer rational scaling. No protocol, browser, CPU, OS, musical payload or waveform changes. All 869 baseline 4:3 scenes and relative frame timestamps match RC8. Simulated-clock full/ESC tests pass for 4:3, 16:9, 683:384 and two extra ratios. No live/hardware or legal clearance. The prior RC8 source derivation and score attribution are retained.

## Stable private promotion
User approved the RC9 visual result. Binary and runtime unchanged. Source PDF and music attribution are now included under music_provenance; reconstruction scripts are archival evidence from RC13. Prior statements of pending tests describe those earlier checkpoints. No hardware verification or legal clearance. See RELEASE.md.
