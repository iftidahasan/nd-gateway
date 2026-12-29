# Android permissions and compatibility

The final permission set depends on Android version, target SDK, device OEM, app distribution method, and whether the app qualifies for required system roles/exceptions.

Potential capabilities:
- Outgoing SMS: `SEND_SMS` and an eligible distribution/role arrangement.
- Incoming SMS: `RECEIVE_SMS`; broad inbox access may require the app to qualify as the default SMS handler or another permitted exception.
- Calls: `CALL_PHONE` for supported call initiation paths.
- Phone/SIM state: applicable phone-state and subscription APIs.
- Call log: `READ_CALL_LOG` is restricted by Google Play policy and Android role/eligibility requirements.

Private sideloading does not remove Android runtime permission restrictions. Do not assume installing the APK grants inbox or system call-log access.

Before implementation, record:
- Manufacturer/model
- Android release and SDK
- Active subscription IDs and SIM slots
- Whether both SIMs can register simultaneously
- Default SMS/Phone role eligibility
- Background execution behavior after reboot, screen-off, Doze and app process death

Never collect OTPs or unrelated private messages by default. Prefer gateway-originated call events over reading the entire system call log.
