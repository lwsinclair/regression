/* autoexec.sas — run before script.sas.
 *
 * OBS=100 caps any DATA step read at 100 rows, a speed guard so the
 * demo stays snappy even on a shared host.
 */
options obs=100;
