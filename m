Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DEE606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KR1d/Cgk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6440C10E0CE;
	Tue, 15 Dec 2026 12:30:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE41710E0CE
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337612; x=1828873612;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=tHO57DLpIr22s30K7JPCKKak/E9ww16Qk2ddtaJojB4=;
 b=KR1d/CgkumwHZ2MJDr5whGf2C+bYnrMl76RWNHcBJtYk/Ze1+AIb+Bhp
 lXtv/JCE8Ew8vSlunqR2uBOCt2gFeAT5V5/aVdaKz14RCZPbyKwfoOXF5
 n7N6DiscqenG0xZGJ4le4yGnNTwrQh1xg7UV/+CjgXvCoyP7QUB1itDLd
 gJanUo8FVJ8RN+Jn7F67ZMhbNoNFx6960Z8ydSbYK+hEOuYf40Lqpqew/
 XV7p7ZXu8bpkuaLoRFzZxHCIs3UCes5NCLnJ8BjJ3rgWy+6PbhMhuoUVL
 HfEn7+oZ7W+i9pWzWwj7eaaKsVwTICfmS6m0LYCpbxdzc5/Qcice8tW6i w==;
X-CSE-ConnectionGUID: TKOLdMm9R2e//wPovI6zuA==
X-CSE-MsgGUID: 6JFObuTKSMatokKbhFBtBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="140789"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="140789"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:51 -0800
X-CSE-ConnectionGUID: 5LV02XFwRSia6H9ymwhl9A==
X-CSE-MsgGUID: poXDp1VaQ/2CxLF5gzEk8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17058315"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:49 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH i-g-t 5/7] tools/intel_vbt_decode: add indented printf helpers
 and use them
Date: Tue, 15 Dec 2026 14:26:22 +0200
Message-ID: <e6f84970812c0277d6dfe38220dec82694137d88.1797337500.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797337500.git.jani.nikula@intel.com>
References: <cover.1797337500.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Most of the printfs in intel_vbt_decode.c have a bunch of leading \t's,
making the format strings difficult to read. Observe that you mostly
have printing of headings and fields, and they could all be printed with
a couple of helpers. Add heading() and field() helpers that take the
indent level as parameter and use them.

Some places need a little bit of unification or other changes to make it
happen:

- Give panel and SDVO panel headings, display toggle lists, ALS entries,
  MIPI config sections and sequences, and DSC blocks a trailing colon.
  In dump_generic_dtd(), put the colon after the panel annotation.

- In dump_child_device(), use "label: value" instead of a question mark
  for the TMDS, DP and HDMI compatibility flags. Use the same separator
  for hsync and vsync in print_detail_timing_data() and
  dump_generic_dtd_entry(), the prepare count in dump_mipi_config(),
  and the sequence block version in dump_mipi_sequence().

- Drop the prefix argument from dump_generic_dtd_entry(); its only
  caller always requested two tabs.

- In dump_headers(), replace tab-aligned VBT and BDB values with the
  usual single space after the colon. Use snprintf() to build each
  "AIM #N offset" title because field() only formats the value.

- In dump_chromaticity(), use a literal percent sign in the 1% maximum
  luminance title now that it is no longer a format string.

- In dump_edp() and dump_mipi_config(), split the multi-line PWM delay
  printf into a heading and two fields under the same version check.

- Print blank lines separately in the display select/remove tables and
  MIPI config dump; field() already terminates the field line.

- In mipi_dump_send_packet() and mipi_dump_i2c(), use print_indent()
  directly so the data bytes can still be appended to the same line.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

This should allow for easiest review:

git show --color-words='\\.|[[:alnum:]_]+|[^[:space:]]'
---
 tools/intel_vbt_decode.c | 1757 ++++++++++++++++++--------------------
 1 file changed, 835 insertions(+), 922 deletions(-)

diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index e853a2bb13ed..9172588dca30 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -110,6 +110,37 @@ static void hex_dump(const void *data, uint32_t size)
 	printf("\n\n");
 }
 
+static void print_indent(int indent)
+{
+	for (int i = 0; i < indent; i++)
+		putchar('\t');
+}
+
+__attribute__((__format__(printf, 3, 4)))
+static void field(int indent, const char *title, const char *format, ...)
+{
+	va_list ap;
+
+	print_indent(indent);
+	printf("%s: ", title);
+	va_start(ap, format);
+	vprintf(format, ap);
+	va_end(ap);
+	putchar('\n');
+}
+
+__attribute__((__format__(printf, 2, 3)))
+static void heading(int indent, const char *format, ...)
+{
+	va_list ap;
+
+	print_indent(indent);
+	va_start(ap, format);
+	vprintf(format, ap);
+	va_end(ap);
+	puts(":");
+}
+
 static bool dump_panel(const struct context *context, int panel_type)
 {
 	return panel_type == context->panel_type ||
@@ -665,58 +696,52 @@ static void dump_general_features(struct context *context,
 {
 	const struct bdb_general_features *features = block_data(block);
 
-	printf("\tPanel fitting: %s (0x%x)\n",
-	       to_str(panel_fitting_str, features->panel_fitting), features->panel_fitting);
-	printf("\tFlexaim: %s\n", YESNO(features->flexaim));
-	printf("\tMessage: %s\n", YESNO(features->msg_enable));
-	printf("\tClear screen: %d\n", features->clear_screen);
-	printf("\tDVO color flip required: %s\n", YESNO(features->color_flip));
-
-	printf("\tExternal VBT: %s\n", YESNO(features->download_ext_vbt));
-	printf("\tLVDS SSC Enable: %s\n", YESNO(features->enable_ssc));
-	printf("\tLVDS SSC frequency: %d MHz (0x%x)\n",
-	       decode_ssc_freq(context, features->ssc_freq),
-	       features->ssc_freq);
-	printf("\tLFP on override: %s\n",
-	       YESNO(features->enable_lfp_on_override));
-	printf("\tDisable SSC on clone: %s\n",
-	       YESNO(features->disable_ssc_ddt));
-	printf("\tUnderscan support for VGA timings: %s\n",
-	       YESNO(features->underscan_vga_timings));
+	field(1, "Panel fitting", "%s (0x%x)",
+	      to_str(panel_fitting_str, features->panel_fitting), features->panel_fitting);
+	field(1, "Flexaim", "%s", YESNO(features->flexaim));
+	field(1, "Message", "%s", YESNO(features->msg_enable));
+	field(1, "Clear screen", "%d", features->clear_screen);
+	field(1, "DVO color flip required", "%s", YESNO(features->color_flip));
+
+	field(1, "External VBT", "%s", YESNO(features->download_ext_vbt));
+	field(1, "LVDS SSC Enable", "%s", YESNO(features->enable_ssc));
+	field(1, "LVDS SSC frequency", "%d MHz (0x%x)",
+	      decode_ssc_freq(context, features->ssc_freq), features->ssc_freq);
+	field(1, "LFP on override", "%s", YESNO(features->enable_lfp_on_override));
+	field(1, "Disable SSC on clone", "%s", YESNO(features->disable_ssc_ddt));
+	field(1, "Underscan support for VGA timings", "%s", YESNO(features->underscan_vga_timings));
 	if (context->bdb->version >= 183)
-		printf("\tDynamic CD clock: %s\n", YESNO(features->display_clock_mode));
+		field(1, "Dynamic CD clock", "%s", YESNO(features->display_clock_mode));
 	else
-		printf("\tReference clock mode: %s\n",
-		       features->display_clock_mode ?
-		       "BTM (Legacy Buffer Through Mode)" :
-		       "DCI (Display Clock Integration)");
-	printf("\tHotplug support in VBIOS: %s\n",
-	       YESNO(features->vbios_hotplug_support));
-
-	printf("\tDisable smooth vision: %s\n",
-	       YESNO(features->disable_smooth_vision));
-	printf("\tSingle DVI for CRT/DVI: %s\n", YESNO(features->single_dvi));
+		field(1, "Reference clock mode", "%s",
+		      features->display_clock_mode ?
+		      "BTM (Legacy Buffer Through Mode)" :
+		      "DCI (Display Clock Integration)");
+	field(1, "Hotplug support in VBIOS", "%s", YESNO(features->vbios_hotplug_support));
+
+	field(1, "Disable smooth vision", "%s", YESNO(features->disable_smooth_vision));
+	field(1, "Single DVI for CRT/DVI", "%s", YESNO(features->single_dvi));
 	if (context->bdb->version >= 181)
-		printf("\tEnable 180 degree rotation: %s\n", YESNO(features->rotate_180));
-	printf("\tInverted FDI Rx polarity: %s\n", YESNO(features->fdi_rx_polarity_inverted));
+		field(1, "Enable 180 degree rotation", "%s", YESNO(features->rotate_180));
+	field(1, "Inverted FDI Rx polarity", "%s", YESNO(features->fdi_rx_polarity_inverted));
 	if (context->bdb->version >= 160) {
-		printf("\tExtended VBIOS mode: %s\n", YESNO(features->vbios_extended_mode));
-		printf("\tCopy iLFP DTD to SDVO LVDS DTD: %s\n", YESNO(features->copy_ilfp_dtd_to_sdvo_lvds_dtd));
-		printf("\tBest fit panel timing algorithm: %s\n", YESNO(features->panel_best_fit_timing));
-		printf("\tIgnore strap state: %s\n", YESNO(features->ignore_strap_state));
+		field(1, "Extended VBIOS mode", "%s", YESNO(features->vbios_extended_mode));
+		field(1, "Copy iLFP DTD to SDVO LVDS DTD", "%s",
+		      YESNO(features->copy_ilfp_dtd_to_sdvo_lvds_dtd));
+		field(1, "Best fit panel timing algorithm", "%s",
+		      YESNO(features->panel_best_fit_timing));
+		field(1, "Ignore strap state", "%s", YESNO(features->ignore_strap_state));
 	}
 
-	printf("\tLegacy monitor detect: %s\n",
-	       YESNO(features->legacy_monitor_detect));
-
-	printf("\tIntegrated CRT: %s\n", YESNO(features->int_crt_support));
-	printf("\tIntegrated TV: %s\n", YESNO(features->int_tv_support));
-	printf("\tIntegrated EFP: %s\n", YESNO(features->int_efp_support));
-	printf("\tDP SSC enable: %s\n", YESNO(features->dp_ssc_enable));
-	printf("\tDP SSC frequency: %d MHz (0x%x)\n",
-	       decode_ssc_freq(context, features->dp_ssc_freq),
-	       features->dp_ssc_freq);
-	printf("\tDP SSC dongle supported: %s\n", YESNO(features->dp_ssc_dongle_supported));
+	field(1, "Legacy monitor detect", "%s", YESNO(features->legacy_monitor_detect));
+
+	field(1, "Integrated CRT", "%s", YESNO(features->int_crt_support));
+	field(1, "Integrated TV", "%s", YESNO(features->int_tv_support));
+	field(1, "Integrated EFP", "%s", YESNO(features->int_efp_support));
+	field(1, "DP SSC enable", "%s", YESNO(features->dp_ssc_enable));
+	field(1, "DP SSC frequency", "%d MHz (0x%x)",
+	      decode_ssc_freq(context, features->dp_ssc_freq), features->dp_ssc_freq);
+	field(1, "DP SSC dongle supported", "%s", YESNO(features->dp_ssc_dongle_supported));
 }
 
 static const char * const inverter_type_str[] = {
@@ -757,63 +782,59 @@ static void dump_backlight_info(struct context *context,
 		return;
 	}
 
-	printf("\tEntry size: %u\n", backlight->entry_size);
+	field(1, "Entry size", "%u", backlight->entry_size);
 
 	for (i = 0; i < ARRAY_SIZE(backlight->data); i++) {
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
 		blc = &backlight->data[i];
 
-		printf("\t\tInverter type: %s (%u)\n",
-		       to_str(inverter_type_str, blc->type), blc->type);
-		printf("\t\tActive low: %s\n", YESNO(blc->active_low_pwm));
-		printf("\t\tPWM freq: %u\n", blc->pwm_freq_hz);
-		printf("\t\tMinimum brightness: %u\n", blc->min_brightness);
+		field(2, "Inverter type", "%s (%u)", to_str(inverter_type_str, blc->type), blc->type);
+		field(2, "Active low", "%s", YESNO(blc->active_low_pwm));
+		field(2, "PWM freq", "%u", blc->pwm_freq_hz);
+		field(2, "Minimum brightness", "%u", blc->min_brightness);
 
 		if (blc->type == 1) {
-			printf("\t\tI2C pin: 0x%02x\n", blc->i2c_pin);
-			printf("\t\tI2C speed: %s (0x%02x)\n",
-			       to_str(i2c_speed_str, blc->i2c_speed), blc->i2c_speed);
-			printf("\t\tI2C address: 0x%02x\n", blc->i2c_address);
-			printf("\t\tI2C command: 0x%02x\n", blc->i2c_command);
+			field(2, "I2C pin", "0x%02x", blc->i2c_pin);
+			field(2, "I2C speed", "%s (0x%02x)",
+			      to_str(i2c_speed_str, blc->i2c_speed), blc->i2c_speed);
+			field(2, "I2C address", "0x%02x", blc->i2c_address);
+			field(2, "I2C command", "0x%02x", blc->i2c_command);
 		}
 
 		if (context->bdb->version < 162)
 			continue;
 
-		printf("\t\tLevel: %u\n", backlight->level[i]);
+		field(2, "Level", "%u", backlight->level[i]);
 
 		if (context->bdb->version < 191)
 			continue;
 
 		control = &backlight->backlight_control[i];
 
-		printf("\t\tControl type: %s (%u)\n",
-		       to_str(control_type_str, control->type), control->type);
-		printf("\t\tController: %u\n", control->controller);
+		field(2, "Control type", "%s (%u)",
+		      to_str(control_type_str, control->type), control->type);
+		field(2, "Controller", "%u", control->controller);
 
 		if (context->bdb->version < 234)
 			continue;
 
-		printf("\t\tBrightness level: %u\n",
-		       backlight->brightness_level[i].level);
-		printf("\t\tBrightness min level: %u\n",
-		       backlight->brightness_min_level[i].level);
+		field(2, "Brightness level", "%u", backlight->brightness_level[i].level);
+		field(2, "Brightness min level", "%u", backlight->brightness_min_level[i].level);
 
 		if (context->bdb->version < 236)
 			continue;
 
-		printf("\t\tBrigthness precision bits: %u\n",
-		       backlight->brightness_precision_bits[i]);
+		field(2, "Brigthness precision bits", "%u", backlight->brightness_precision_bits[i]);
 
 		if (context->bdb->version < 239)
 			continue;
 
-		printf("\t\tHDR DPCD refresh timeout: %.2f ms\n",
-		       backlight->hdr_dpcd_refresh_timeout[i] / 100.0);
+		field(2, "HDR DPCD refresh timeout", "%.2f ms",
+		      backlight->hdr_dpcd_refresh_timeout[i] / 100.0);
 	}
 }
 
@@ -1044,15 +1065,12 @@ static void dump_hmdi_max_data_rate(uint8_t hdmi_max_data_rate)
 	};
 
 	if (hdmi_max_data_rate >= ARRAY_SIZE(max_data_rate))
-		printf("\t\tHDMI max data rate: <unknown> (0x%02x)\n",
-		       hdmi_max_data_rate);
+		field(2, "HDMI max data rate", "<unknown> (0x%02x)", hdmi_max_data_rate);
 	else if (hdmi_max_data_rate == HDMI_MAX_DATA_RATE_PLATFORM)
-		printf("\t\tHDMI max data rate: <platform max> (0x%02x)\n",
-		       hdmi_max_data_rate);
+		field(2, "HDMI max data rate", "<platform max> (0x%02x)", hdmi_max_data_rate);
 	else
-		printf("\t\tHDMI max data rate: %d MHz (0x%02x)\n",
-		       max_data_rate[hdmi_max_data_rate],
-		       hdmi_max_data_rate);
+		field(2, "HDMI max data rate", "%d MHz (0x%02x)",
+		      max_data_rate[hdmi_max_data_rate], hdmi_max_data_rate);
 }
 
 static int parse_dp_max_link_rate_216(uint8_t dp_max_link_rate)
@@ -1093,11 +1111,9 @@ static void dump_dp_max_link_rate(uint16_t version, uint8_t dp_max_link_rate)
 		link_rate = parse_dp_max_link_rate_216(dp_max_link_rate);
 
 	if (link_rate == 0)
-		printf("\t\tDP max link rate: <platform max> (0x%02x)\n",
-		       dp_max_link_rate);
+		field(2, "DP max link rate", "<platform max> (0x%02x)", dp_max_link_rate);
 	else
-		printf("\t\tDP max link rate: %g Gbps (0x%02x)\n",
-		       link_rate / 100.0f, dp_max_link_rate);
+		field(2, "DP max link rate", "%g Gbps (0x%02x)", link_rate / 100.0f, dp_max_link_rate);
 }
 
 static const char * const dp_vswing_str[] = {
@@ -1143,7 +1159,7 @@ static void dump_edp_data_rate_override(uint32_t edp_data_rate_override)
 
 	edp_data_rate_override &= BDB_263_VBT_EDP_RATES_MASK;
 
-	printf("\t\teDP data rate override:\n");
+	heading(2, "eDP data rate override");
 
 	if (!edp_data_rate_override) {
 		printf("\t\t\t(none)\n");
@@ -1161,152 +1177,151 @@ static void dump_child_device(struct context *context,
 	if (!child->device_type)
 		return;
 
-	printf("\tChild device info:\n");
-	printf("\t\tDevice handle: 0x%04x (%s)\n", child->handle,
-	       child_device_handle(context, child->handle));
-	printf("\t\tDevice type: 0x%04x (%s)\n", child->device_type,
-	       child_device_type(child->device_type));
+	heading(1, "Child device info");
+	field(2, "Device handle", "0x%04x (%s)",
+	      child->handle, child_device_handle(context, child->handle));
+	field(2, "Device type", "0x%04x (%s)",
+	      child->device_type, child_device_type(child->device_type));
 	dump_child_device_type_bits(child->device_type);
 
 	if (context->bdb->version < 152) {
-		printf("\t\tSignature: %.*s\n", (int)sizeof(child->device_id), child->device_id);
+		field(2, "Signature", "%.*s", (int)sizeof(child->device_id), child->device_id);
 	} else {
-		printf("\t\tI2C speed: %s (0x%02x)\n",
-		       to_str(i2c_speed_str, child->i2c_speed), child->i2c_speed);
+		field(2, "I2C speed", "%s (0x%02x)",
+		      to_str(i2c_speed_str, child->i2c_speed), child->i2c_speed);
 
 		if (context->bdb->version >= 158) {
-			printf("\t\tDP onboard redriver:\n");
-			printf("\t\t\tpresent: %s\n",
-			       YESNO((child->dp_onboard_redriver_present)));
-			printf("\t\t\tvswing: %s (0x%x)\n",
-			       to_str(dp_vswing_str, child->dp_onboard_redriver_vswing),
-			       child->dp_onboard_redriver_vswing);
-			printf("\t\t\tpre-emphasis: %s (0x%x)\n",
-			       to_str(dp_preemph_str, child->dp_onboard_redriver_preemph),
-			       child->dp_onboard_redriver_preemph);
-
-			printf("\t\tDP ondock redriver:\n");
-			printf("\t\t\tpresent: %s\n",
-			       YESNO((child->dp_ondock_redriver_present)));
-			printf("\t\t\tvswing: %s (0x%x)\n",
-			       to_str(dp_vswing_str, child->dp_ondock_redriver_vswing),
-			       child->dp_ondock_redriver_vswing);
-			printf("\t\t\tpre-emphasis: %s (0x%x)\n",
-			       to_str(dp_preemph_str, child->dp_ondock_redriver_preemph),
-			       child->dp_ondock_redriver_preemph);
+			heading(2, "DP onboard redriver");
+			field(3, "present", "%s", YESNO((child->dp_onboard_redriver_present)));
+			field(3, "vswing", "%s (0x%x)",
+			      to_str(dp_vswing_str, child->dp_onboard_redriver_vswing),
+			      child->dp_onboard_redriver_vswing);
+			field(3, "pre-emphasis", "%s (0x%x)",
+			      to_str(dp_preemph_str, child->dp_onboard_redriver_preemph),
+			      child->dp_onboard_redriver_preemph);
+
+			heading(2, "DP ondock redriver");
+			field(3, "present", "%s", YESNO((child->dp_ondock_redriver_present)));
+			field(3, "vswing", "%s (0x%x)",
+			      to_str(dp_vswing_str, child->dp_ondock_redriver_vswing),
+			      child->dp_ondock_redriver_vswing);
+			field(3, "pre-emphasis", "%s (0x%x)",
+			      to_str(dp_preemph_str, child->dp_ondock_redriver_preemph),
+			      child->dp_ondock_redriver_preemph);
 		}
 
 		if (context->bdb->version >= 204)
 			dump_hmdi_max_data_rate(child->hdmi_max_data_rate);
 		if (context->bdb->version >= 169)
-			printf("\t\tHDMI level shifter value: 0x%02x\n", child->hdmi_level_shifter_value);
+			field(2, "HDMI level shifter value", "0x%02x",
+			      child->hdmi_level_shifter_value);
 
 		if (context->bdb->version >= 161)
-			printf("\t\tOffset to DTD buffer for edidless CHILD: 0x%02x\n", child->dtd_buf_ptr);
+			field(2, "Offset to DTD buffer for edidless CHILD", "0x%02x",
+			      child->dtd_buf_ptr);
 
 		if (context->bdb->version >= 251)
-			printf("\t\tDisable compression for external DP/HDMI: %s\n",
-			       YESNO(child->disable_compression_for_ext_disp));
+			field(2, "Disable compression for external DP/HDMI", "%s",
+			      YESNO(child->disable_compression_for_ext_disp));
 		if (context->bdb->version >= 235)
-			printf("\t\tLTTPR Mode: %stransparent\n",
-			       child->lttpr_non_transparent ? "non-" : "");
+			field(2, "LTTPR Mode", "%stransparent",
+			      child->lttpr_non_transparent ? "non-" : "");
 		if (context->bdb->version >= 202)
-			printf("\t\tDual pipe ganged eDP: %s\n", YESNO(child->ganged_edp));
+			field(2, "Dual pipe ganged eDP", "%s", YESNO(child->ganged_edp));
 		if (context->bdb->version >= 198) {
-			printf("\t\tCompression method CPS: %s\n", YESNO(child->compression_method_cps));
-			printf("\t\tCompression enable: %s\n", YESNO(child->compression_enable));
+			field(2, "Compression method CPS", "%s", YESNO(child->compression_method_cps));
+			field(2, "Compression enable", "%s", YESNO(child->compression_enable));
 		}
 		if (context->bdb->version >= 161)
-			printf("\t\tEdidless EFP: %s\n", YESNO(child->edidless_efp));
+			field(2, "Edidless EFP", "%s", YESNO(child->edidless_efp));
 
 		if (context->bdb->version >= 198)
-			printf("\t\tCompression structure index: %d\n", child->compression_structure_index);
+			field(2, "Compression structure index", "%d",
+			      child->compression_structure_index);
 
 		if (context->bdb->version >= 237) {
-			printf("\t\tHDMI Max FRL rate valid: %s\n",
-			       YESNO(child->hdmi_max_frl_rate_valid));
-			printf("\t\tHDMI Max FRL rate: %s (0x%x)\n",
-			       to_str(hdmi_frl_rate_str, child->hdmi_max_frl_rate),
-			       child->hdmi_max_frl_rate);
+			field(2, "HDMI Max FRL rate valid", "%s",
+			      YESNO(child->hdmi_max_frl_rate_valid));
+			field(2, "HDMI Max FRL rate", "%s (0x%x)",
+			      to_str(hdmi_frl_rate_str, child->hdmi_max_frl_rate),
+			      child->hdmi_max_frl_rate);
 		}
 	}
 
-	printf("\t\tAIM offset: %d\n", child->addin_offset);
-	printf("\t\tDVO Port: %s (0x%02x)\n",
-	       dvo_port(child->dvo_port), child->dvo_port);
+	field(2, "AIM offset", "%d", child->addin_offset);
+	field(2, "DVO Port", "%s (0x%02x)", dvo_port(child->dvo_port), child->dvo_port);
 
-	printf("\t\tAIM I2C pin: 0x%02x\n", child->i2c_pin);
-	printf("\t\tAIM Target address: 0x%02x\n", child->target_addr);
-	printf("\t\tDDC pin: 0x%02x\n", child->ddc_pin);
-	printf("\t\tEDID buffer ptr: 0x%02x\n", child->edid_ptr);
-	printf("\t\tDVO config: 0x%02x\n", child->dvo_cfg);
+	field(2, "AIM I2C pin", "0x%02x", child->i2c_pin);
+	field(2, "AIM Target address", "0x%02x", child->target_addr);
+	field(2, "DDC pin", "0x%02x", child->ddc_pin);
+	field(2, "EDID buffer ptr", "0x%02x", child->edid_ptr);
+	field(2, "DVO config", "0x%02x", child->dvo_cfg);
 
 	if (context->bdb->version < 155) {
-		printf("\t\tDVO2 Port: 0x%02x (%s)\n", child->dvo2_port, dvo_port(child->dvo2_port));
-		printf("\t\tI2C2 pin: 0x%02x\n", child->i2c2_pin);
-		printf("\t\tTarget2 address: 0x%02x\n", child->target2_addr);
-		printf("\t\tDDC2 pin: 0x%02x\n", child->ddc2_pin);
+		field(2, "DVO2 Port", "0x%02x (%s)", child->dvo2_port, dvo_port(child->dvo2_port));
+		field(2, "I2C2 pin", "0x%02x", child->i2c2_pin);
+		field(2, "Target2 address", "0x%02x", child->target2_addr);
+		field(2, "DDC2 pin", "0x%02x", child->ddc2_pin);
 	} else {
 		if (context->bdb->version >= 244)
-			printf("\t\teDP/DP max lane count: X%d\n", child->dp_max_lane_count + 1);
+			field(2, "eDP/DP max lane count", "X%d", child->dp_max_lane_count + 1);
 		if (context->bdb->version >= 218)
-			printf("\t\tUse VBT vswing/premph table: %s\n", YESNO(child->use_vbt_vswing));
+			field(2, "Use VBT vswing/premph table", "%s", YESNO(child->use_vbt_vswing));
 		if (context->bdb->version >= 196) {
-			printf("\t\tHPD sense invert: %s\n", YESNO(child->hpd_invert));
-			printf("\t\tIboost enable: %s\n", YESNO(child->iboost));
+			field(2, "HPD sense invert", "%s", YESNO(child->hpd_invert));
+			field(2, "Iboost enable", "%s", YESNO(child->iboost));
 		}
 		if (context->bdb->version >= 192)
-			printf("\t\tOnboard LSPCON: %s\n", YESNO(child->lspcon));
+			field(2, "Onboard LSPCON", "%s", YESNO(child->lspcon));
 		if (context->bdb->version >= 184)
-			printf("\t\tLane reversal: %s\n", YESNO(child->lane_reversal));
+			field(2, "Lane reversal", "%s", YESNO(child->lane_reversal));
 		if (context->bdb->version >= 158)
-			printf("\t\tEFP routed through dock: %s\n", YESNO(child->efp_routed));
+			field(2, "EFP routed through dock", "%s", YESNO(child->efp_routed));
 
 		if (context->bdb->version >= 158) {
-			printf("\t\tTMDS compatible? %s\n", YESNO(child->tmds_support));
-			printf("\t\tDP compatible? %s\n", YESNO(child->dp_support));
-			printf("\t\tHDMI compatible? %s\n", YESNO(child->hdmi_support));
+			field(2, "TMDS compatible", "%s", YESNO(child->tmds_support));
+			field(2, "DP compatible", "%s", YESNO(child->dp_support));
+			field(2, "HDMI compatible", "%s", YESNO(child->hdmi_support));
 		}
 
-		printf("\t\tAux channel: %s (0x%02x)\n",
-		       aux_ch(child->aux_channel), child->aux_channel);
+		field(2, "Aux channel", "%s (0x%02x)", aux_ch(child->aux_channel), child->aux_channel);
 
-		printf("\t\tDongle detect: 0x%02x\n", child->dongle_detect);
+		field(2, "Dongle detect", "0x%02x", child->dongle_detect);
 	}
 
-	printf("\t\tIntegrated encoder instead of SDVO: %s\n", YESNO(child->integrated_encoder));
-	printf("\t\tHotplug connect status: 0x%02x\n", child->hpd_status);
-	printf("\t\tSDVO stall signal available: %s\n", YESNO(child->sdvo_stall));
-	printf("\t\tPipe capabilities: 0x%02x\n", child->pipe_cap);
+	field(2, "Integrated encoder instead of SDVO", "%s", YESNO(child->integrated_encoder));
+	field(2, "Hotplug connect status", "0x%02x", child->hpd_status);
+	field(2, "SDVO stall signal available", "%s", YESNO(child->sdvo_stall));
+	field(2, "Pipe capabilities", "0x%02x", child->pipe_cap);
 
-	printf("\t\tDVO wiring: 0x%02x\n", child->dvo_wiring);
+	field(2, "DVO wiring", "0x%02x", child->dvo_wiring);
 
 	if (context->bdb->version < 171) {
-		printf("\t\tDVO2 wiring: 0x%02x\n", child->dvo2_wiring);
+		field(2, "DVO2 wiring", "0x%02x", child->dvo2_wiring);
 	} else {
-		printf("\t\tMIPI bridge type: %02x (%s)\n", child->mipi_bridge_type,
-		       to_str(mipi_bridge_type_str, child->mipi_bridge_type));
+		field(2, "MIPI bridge type", "%02x (%s)",
+		      child->mipi_bridge_type, to_str(mipi_bridge_type_str, child->mipi_bridge_type));
 	}
 
-	printf("\t\tDevice class extension: 0x%02x\n", child->extended_type);
+	field(2, "Device class extension", "0x%02x", child->extended_type);
 
-	printf("\t\tDVO function: 0x%02x\n", child->dvo_function);
+	field(2, "DVO function", "0x%02x", child->dvo_function);
 
 	if (context->bdb->version >= 209) {
-		printf("\t\tDP port trace length: 0x%x\n", child->dp_port_trace_length);
-		printf("\t\tThunderbolt port: %s\n", YESNO(child->tbt));
+		field(2, "DP port trace length", "0x%x", child->dp_port_trace_length);
+		field(2, "Thunderbolt port", "%s", YESNO(child->tbt));
 	}
 	if (context->bdb->version >= 195)
-		printf("\t\tDP USB type C support: %s\n", YESNO(child->dp_usb_type_c));
+		field(2, "DP USB type C support", "%s", YESNO(child->dp_usb_type_c));
 
 	if (context->bdb->version >= 195) {
-		printf("\t\t2X DP GPIO index: 0x%02x\n", child->dp_gpio_index);
-		printf("\t\t2X DP GPIO pin number: 0x%02x\n", child->dp_gpio_pin_num);
+		field(2, "2X DP GPIO index", "0x%02x", child->dp_gpio_index);
+		field(2, "2X DP GPIO pin number", "0x%02x", child->dp_gpio_pin_num);
 	}
 
 	if (context->bdb->version >= 196) {
-		printf("\t\tIBoost level for DP/eDP: 0x%02x\n", child->dp_iboost_level);
-		printf("\t\tIBoost level for HDMI: 0x%02x\n", child->hdmi_iboost_level);
+		field(2, "IBoost level for DP/eDP", "0x%02x", child->dp_iboost_level);
+		field(2, "IBoost level for HDMI", "0x%02x", child->hdmi_iboost_level);
 	}
 
 	if (context->bdb->version >= 216)
@@ -1314,14 +1329,15 @@ static void dump_child_device(struct context *context,
 				      child->dp_max_link_rate);
 
 	if (context->bdb->version >= 256)
-		printf("\t\tEFP panel index: %d\n", child->efp_index);
+		field(2, "EFP panel index", "%d", child->efp_index);
 
 	if (context->bdb->version >= 263)
 		dump_edp_data_rate_override(child->edp_data_rate_override);
 
 	if (context->bdb->version >= 264) {
-		printf("\t\tDedicated External TC Port: %s\n", YESNO(child->dedicated_external));
-		printf("\t\tPort supports dynamic DDI allocation in TCSS: %s\n", YESNO(child->dyn_port_over_tc));
+		field(2, "Dedicated External TC Port", "%s", YESNO(child->dedicated_external));
+		field(2, "Port supports dynamic DDI allocation in TCSS", "%s",
+		      YESNO(child->dyn_port_over_tc));
 	}
 }
 
@@ -1355,21 +1371,18 @@ static void dump_general_definitions(struct context *context,
 	const struct bdb_general_definitions *defs = block_data(block);
 	int child_dev_num;
 
-	printf("\tCRT DDC GMBUS addr: 0x%02x\n", defs->crt_ddc_gmbus_pin);
-	printf("\tUse DPMS on AIM devices: %s\n", YESNO(defs->dpms_aim));
-	printf("\tSkip CRT detect at boot: %s\n",
-	       YESNO(defs->skip_boot_crt_detect));
-	printf("\tUse Non ACPI DPMS CRT power states: %s\n",
-	       YESNO(defs->dpms_non_acpi));
-	printf("\tBoot display type: 0x%02x%02x\n", defs->boot_display[1],
-	       defs->boot_display[0]);
-	printf("\tChild device size: %d\n", defs->child_dev_size);
+	field(1, "CRT DDC GMBUS addr", "0x%02x", defs->crt_ddc_gmbus_pin);
+	field(1, "Use DPMS on AIM devices", "%s", YESNO(defs->dpms_aim));
+	field(1, "Skip CRT detect at boot", "%s", YESNO(defs->skip_boot_crt_detect));
+	field(1, "Use Non ACPI DPMS CRT power states", "%s", YESNO(defs->dpms_non_acpi));
+	field(1, "Boot display type", "0x%02x%02x", defs->boot_display[1], defs->boot_display[0]);
+	field(1, "Child device size", "%d", defs->child_dev_size);
 
 	if (!defs->child_dev_size)
 		return;
 
 	child_dev_num = (block->size - sizeof(*defs)) / defs->child_dev_size;
-	printf("\tChild device count: %d\n", child_dev_num);
+	field(1, "Child device count", "%d", child_dev_num);
 
 	dump_child_devices(context, defs->devices,
 			   child_dev_num, defs->child_dev_size);
@@ -1380,8 +1393,8 @@ static void dump_display_toggle(struct context *context,
 {
 	const struct bdb_display_toggle *t = block_data(block);
 
-	printf("\tFeature bits: 0x%02x\n", t->feature_bits);
-	printf("\tNum entries: %d\n", t->num_entries);
+	field(1, "Feature bits", "0x%02x", t->feature_bits);
+	field(1, "Num entries", "%d", t->num_entries);
 
 	for (int i = 0; i < t->num_entries; i++)
 		printf("\tToggle list #%d: %s (0x%04x)\n",
@@ -1396,42 +1409,42 @@ static void dump_mode_support_list(struct context *context,
 		block_data(block) + block->size - sizeof(*l);
 	const uint8_t *mode_number = block_data(block);
 
-	printf("\tIntel mode numbers:\n");
+	heading(1, "Intel mode numbers");
 	for (int i = 0; i < l->mode_list_length; i++)
 		printf("\t\t0x%02x\n", mode_number[i]);
 
-	printf("\tMode list length: %d\n", l->mode_list_length);
+	field(1, "Mode list length", "%d", l->mode_list_length);
 }
 
 static void dump_generic_mode_table_base(const struct generic_mode_table *t)
 {
-	printf("\tResolution: %dx%d\n", t->x_res, t->y_res);
-	printf("\tColor depths: 0x%02x\n", t->color_depths);
-	printf("\tRefresh rates: %d %d %d Hz\n",
-	       t->refresh_rate[0], t->refresh_rate[1], t->refresh_rate[2]);
-	printf("\tReserved: 0x%02x\n", t->reserved);
-	printf("\tText columns: %d\n", t->text_cols);
-	printf("\tText rows: %d\n", t->text_rows);
-	printf("\tFont height: %d\n", t->font_height);
-	printf("\tPage size: 0x%04x\n", t->page_size);
-	printf("\tMisc: 0x%02x\n", t->misc);
+	field(1, "Resolution", "%dx%d", t->x_res, t->y_res);
+	field(1, "Color depths", "0x%02x", t->color_depths);
+	field(1, "Refresh rates", "%d %d %d Hz",
+	      t->refresh_rate[0], t->refresh_rate[1], t->refresh_rate[2]);
+	field(1, "Reserved", "0x%02x", t->reserved);
+	field(1, "Text columns", "%d", t->text_cols);
+	field(1, "Text rows", "%d", t->text_rows);
+	field(1, "Font height", "%d", t->font_height);
+	field(1, "Page size", "0x%04x", t->page_size);
+	field(1, "Misc", "0x%02x", t->misc);
 }
 
 static void dump_generic_mode_timings(const struct generic_mode_timings *t)
 {
-	printf("\t\tDotclock: %d kHz\n", t->dotclock_khz);
-	printf("\t\tHorizontal active: %d\n", t->hdisplay+1);
-	printf("\t\tHorizontal total: %d\n", t->htotal+1);
-	printf("\t\tHorizontal blank start: %d\n", t->hblank_start+1);
-	printf("\t\tHorizontal blank end: %d\n", t->hblank_end+1);
-	printf("\t\tHorizontal sync start: %d\n", t->hsync_start+1);
-	printf("\t\tHorizontal sync end: %d\n", t->hsync_end+1);
-	printf("\t\tVertical active: %d\n", t->vdisplay+1);
-	printf("\t\tVertical total: %d\n", t->vtotal+1);
-	printf("\t\tVertical blank start: %d\n", t->vblank_start+1);
-	printf("\t\tVertical blank end: %d\n", t->vblank_end+1);
-	printf("\t\tVertical sync start: %d\n", t->vsync_start+1);
-	printf("\t\tVertical sync end: %d\n", t->vsync_end+1);
+	field(2, "Dotclock", "%d kHz", t->dotclock_khz);
+	field(2, "Horizontal active", "%d", t->hdisplay+1);
+	field(2, "Horizontal total", "%d", t->htotal+1);
+	field(2, "Horizontal blank start", "%d", t->hblank_start+1);
+	field(2, "Horizontal blank end", "%d", t->hblank_end+1);
+	field(2, "Horizontal sync start", "%d", t->hsync_start+1);
+	field(2, "Horizontal sync end", "%d", t->hsync_end+1);
+	field(2, "Vertical active", "%d", t->vdisplay+1);
+	field(2, "Vertical total", "%d", t->vtotal+1);
+	field(2, "Vertical blank start", "%d", t->vblank_start+1);
+	field(2, "Vertical blank end", "%d", t->vblank_end+1);
+	field(2, "Vertical sync start", "%d", t->vsync_start+1);
+	field(2, "Vertical sync end", "%d", t->vsync_end+1);
 }
 
 static void dump_generic_mode_table_alm(const struct bdb_block *block)
@@ -1441,14 +1454,14 @@ static void dump_generic_mode_table_alm(const struct bdb_block *block)
 	dump_generic_mode_table_base(&t->table);
 
 	for (int i = 0; i < ARRAY_SIZE(t->timings); i++) {
-		printf("\t#%d timings:\n", i+1);
+		heading(1, "#%d timings", i+1);
 		dump_generic_mode_timings(&t->timings[i].timings);
-		printf("\t\tWatermark for 8 bpp: %d SW\n", t->timings[i].wm_8bpp);
-		printf("\t\tBurst length for 8 bpp: %d SW\n", 4*(t->timings[i].burst_8bpp+1));
-		printf("\t\tWatermark for 16 bpp: %d SW\n", t->timings[i].wm_16bpp+1);
-		printf("\t\tBurst length for 16 bpp: %d SW\n", 4*(t->timings[i].burst_16bpp+1));
-		printf("\t\tWatermark for 32 bpp: %d SW\n", t->timings[i].wm_32bpp+1);
-		printf("\t\tBurst length for 32 bpp: %d SW\n", 4*(t->timings[i].burst_32bpp+1));
+		field(2, "Watermark for 8 bpp", "%d SW", t->timings[i].wm_8bpp);
+		field(2, "Burst length for 8 bpp", "%d SW", 4*(t->timings[i].burst_8bpp+1));
+		field(2, "Watermark for 16 bpp", "%d SW", t->timings[i].wm_16bpp+1);
+		field(2, "Burst length for 16 bpp", "%d SW", 4*(t->timings[i].burst_16bpp+1));
+		field(2, "Watermark for 32 bpp", "%d SW", t->timings[i].wm_32bpp+1);
+		field(2, "Burst length for 32 bpp", "%d SW", 4*(t->timings[i].burst_32bpp+1));
 	}
 }
 
@@ -1456,12 +1469,12 @@ static void dump_generic_mode_table_mgm(const struct bdb_block *block)
 {
 	const struct bdb_generic_mode_table_mgm *t = block_data(block);
 
-	printf("\tMode flag: 0x%04x\n", t->mode_flag);
+	field(1, "Mode flag", "0x%04x", t->mode_flag);
 
 	dump_generic_mode_table_base(&t->table);
 
 	for (int i = 0; i < ARRAY_SIZE(t->timings); i++) {
-		printf("\t#%d timings:\n", i+1);
+		heading(1, "#%d timings", i+1);
 		dump_generic_mode_timings(&t->timings[i]);
 	}
 }
@@ -1487,8 +1500,8 @@ static void dump_reg_table(struct context *context,
 	const void *data = (const void *)t + sizeof(*t);
 	const void *end = (const void *)t + block->size - 2;
 
-	printf("\tTable Id: 0x%0x\n", t->table_id);
-	printf("\tData access size: 0x%02x\n", t->data_access_size);
+	field(1, "Table Id", "0x%0x", t->table_id);
+	field(1, "Data access size", "0x%02x", t->data_access_size);
 
 	switch (t->data_access_size) {
 	case 0xce:
@@ -1510,8 +1523,7 @@ static void dump_reg_table(struct context *context,
 		return;
 	}
 
-	printf("\tTable end marker: 0x%04x\n",
-	       *(const uint16_t *)end);
+	field(1, "Table end marker", "0x%04x", *(const uint16_t *)end);
 }
 
 static void dump_mode_removal_table(struct context *context,
@@ -1520,25 +1532,24 @@ static void dump_mode_removal_table(struct context *context,
 	const struct bdb_mode_removal *r = block_data(block);
 	int num_entries = (block->size - sizeof(*r) - 2) / r->row_size;
 
-	printf("\tNum entries: %d\n", num_entries);
-	printf("\tRow size: %d\n", r->row_size);
+	field(1, "Num entries", "%d", num_entries);
+	field(1, "Row size", "%d", r->row_size);
 
 	for (int i = 0; i < num_entries; i++) {
 		const struct mode_removal_table *mode =
 			(const void*)&r->modes[0] + i * r->row_size;
 
-		printf("\tEntry #%d:\n", i + 1);
-		printf("\t\tResolution: %dx%d\n", mode->x_res, mode->y_res);
-		printf("\t\tBits per pixel: 0x%02x\n", mode->bpp);
-		printf("\t\tRefresh rate: 0x%04x\n", mode->refresh_rate);
-		printf("\t\tRemoval flags: 0x%02x\n", mode->removal_flags);
+		heading(1, "Entry #%d", i + 1);
+		field(2, "Resolution", "%dx%d", mode->x_res, mode->y_res);
+		field(2, "Bits per pixel", "0x%02x", mode->bpp);
+		field(2, "Refresh rate", "0x%04x", mode->refresh_rate);
+		field(2, "Removal flags", "0x%02x", mode->removal_flags);
 
 		if (r->row_size >= 10)
-			printf("\t\tPanel flags: 0x%04x\n", mode->panel_flags);
+			field(2, "Panel flags", "0x%04x", mode->panel_flags);
 	}
 
-	printf("\tTerminator: 0x%04x\n",
-	       *(const u16*)(block_data(block) + block->size - 2));
+	field(1, "Terminator", "0x%04x", *(const u16*)(block_data(block) + block->size - 2));
 }
 
 static void dump_legacy_child_devices(struct context *context,
@@ -1547,13 +1558,13 @@ static void dump_legacy_child_devices(struct context *context,
 	const struct bdb_legacy_child_devices *defs = block_data(block);
 	int child_dev_num;
 
-	printf("\tChild device size: %d\n", defs->child_dev_size);
+	field(1, "Child device size", "%d", defs->child_dev_size);
 
 	if (!defs->child_dev_size)
 		return;
 
 	child_dev_num = (block->size - sizeof(*defs)) / defs->child_dev_size;
-	printf("\tChild device count: %d\n", child_dev_num);
+	field(1, "Child device count", "%d", child_dev_num);
 
 	dump_child_devices(context, defs->devices,
 			   child_dev_num, defs->child_dev_size);
@@ -1592,17 +1603,15 @@ static void dump_lfp_options(struct context *context,
 {
 	const struct bdb_lfp_options *options = block_data(block);
 
-	printf("\tPanel type: %d\n", options->panel_type);
+	field(1, "Panel type", "%d", options->panel_type);
 	if (context->bdb->version >= 212)
-		printf("\tPanel type 2: %d\n", options->panel_type2);
-	printf("\tLVDS EDID available: %s\n", YESNO(options->lvds_edid));
-	printf("\tPixel dither: %s\n", YESNO(options->pixel_dither));
-	printf("\tPFIT auto ratio: %s\n", YESNO(options->pfit_ratio_auto));
-	printf("\tPFIT enhanced graphics mode: %s\n",
-	       YESNO(options->pfit_gfx_mode_enhanced));
-	printf("\tPFIT enhanced text mode: %s\n",
-	       YESNO(options->pfit_text_mode_enhanced));
-	printf("\tPFIT mode: %d\n", options->pfit_mode);
+		field(1, "Panel type 2", "%d", options->panel_type2);
+	field(1, "LVDS EDID available", "%s", YESNO(options->lvds_edid));
+	field(1, "Pixel dither", "%s", YESNO(options->pixel_dither));
+	field(1, "PFIT auto ratio", "%s", YESNO(options->pfit_ratio_auto));
+	field(1, "PFIT enhanced graphics mode", "%s", YESNO(options->pfit_gfx_mode_enhanced));
+	field(1, "PFIT enhanced text mode", "%s", YESNO(options->pfit_text_mode_enhanced));
+	field(1, "PFIT mode", "%d", options->pfit_mode);
 
 	if (block->size < 14)
 		return;
@@ -1613,59 +1622,51 @@ static void dump_lfp_options(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
 		val = panel_bits(options->lvds_panel_channel_bits, i, 2);
-		printf("\t\tChannel type: %s (0x%x)\n",
-		       to_str(channel_type_str, val), val);
+		field(2, "Channel type", "%s (0x%x)", to_str(channel_type_str, val), val);
 
-		printf("\t\tSSC: %s\n",
-		       YESNO(panel_bool(options->ssc_bits, i)));
+		field(2, "SSC", "%s", YESNO(panel_bool(options->ssc_bits, i)));
 
 		val = panel_bool(options->ssc_freq, i);
-		printf("\t\tSSC frequency: %d MHz (0x%x)\n",
-		       decode_ssc_freq(context, val), val);
+		field(2, "SSC frequency", "%d MHz (0x%x)", decode_ssc_freq(context, val), val);
 
-		printf("\t\tDisable SSC in dual display twin: %s\n",
-		       YESNO(panel_bool(options->ssc_ddt, i)));
+		field(2, "Disable SSC in dual display twin", "%s",
+		      YESNO(panel_bool(options->ssc_ddt, i)));
 
 		if (block->size < 16)
 			continue;
 
 		val = panel_bool(options->panel_color_depth, i);
-		printf("\t\tPanel color depth: %d (0x%x)\n",
-		       val ? 24 : 18, val);
+		field(2, "Panel color depth", "%d (0x%x)", val ? 24 : 18, val);
 
 		if (block->size < 24)
 			continue;
 
 		val = panel_bits(options->dps_panel_type_bits, i, 2);
-		printf("\t\tDPS type: %s (0x%x)\n",
-		       to_str(dps_type_str, val), val);
+		field(2, "DPS type", "%s (0x%x)", to_str(dps_type_str, val), val);
 
 		val = panel_bits(options->blt_control_type_bits, i, 2);
-		printf("\t\tBacklight type: %s (0x%x)\n",
-		       to_str(blt_type_str, val), val);
+		field(2, "Backlight type", "%s (0x%x)", to_str(blt_type_str, val), val);
 
 		if (context->bdb->version < 200)
 			continue;
 
-		printf("\t\tLCDVCC on during S0 state: %s\n",
-		       YESNO(panel_bool(options->lcdvcc_s0_enable, i)));
+		field(2, "LCDVCC on during S0 state", "%s",
+		      YESNO(panel_bool(options->lcdvcc_s0_enable, i)));
 
 		if (context->bdb->version < 228)
 			continue;
 
 		val = panel_bits((options->rotation), i, 2);
-		printf("\t\tPanel rotation: %d degrees (0x%x)\n",
-		       val * 90, val);
+		field(2, "Panel rotation", "%d degrees (0x%x)", val * 90, val);
 
 		if (context->bdb->version < 240)
 			continue;
 
 		val = panel_bits((options->position), i, 2);
-		printf("\t\tPanel position: %s (0x%x)\n",
-		       to_str(pos_type_str, val), val);
+		field(2, "Panel position", "%s (0x%x)", to_str(pos_type_str, val), val);
 	}
 }
 
@@ -1674,39 +1675,32 @@ static void dump_lfp_data_ptrs(struct context *context,
 {
 	const struct bdb_lfp_data_ptrs *ptrs = block_data(block);
 
-	printf("\tNumber of entries: %d\n", ptrs->num_entries);
+	field(1, "Number of entries", "%d", ptrs->num_entries);
 
 	for (int i = 0; i < 16; i++) {
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
 		if (ptrs->num_entries >= 1) {
-			printf("\t\tFP timing offset: %d\n",
-			       ptrs->ptr[i].fp_timing.offset);
-			printf("\t\tFP timing table size: %d\n",
-			       ptrs->ptr[i].fp_timing.table_size);
+			field(2, "FP timing offset", "%d", ptrs->ptr[i].fp_timing.offset);
+			field(2, "FP timing table size", "%d", ptrs->ptr[i].fp_timing.table_size);
 		}
 		if (ptrs->num_entries >= 2) {
-			printf("\t\tDVO timing offset: %d\n",
-			       ptrs->ptr[i].dvo_timing.offset);
-			printf("\t\tDVO timing table size: %d\n",
-			       ptrs->ptr[i].dvo_timing.table_size);
+			field(2, "DVO timing offset", "%d", ptrs->ptr[i].dvo_timing.offset);
+			field(2, "DVO timing table size", "%d", ptrs->ptr[i].dvo_timing.table_size);
 		}
 		if (ptrs->num_entries >= 3) {
-			printf("\t\tPanel PnP ID offset: %d\n",
-			       ptrs->ptr[i].panel_pnp_id.offset);
-			printf("\t\tPanel PnP ID table size: %d\n",
-			       ptrs->ptr[i].panel_pnp_id.table_size);
+			field(2, "Panel PnP ID offset", "%d", ptrs->ptr[i].panel_pnp_id.offset);
+			field(2, "Panel PnP ID table size", "%d",
+			      ptrs->ptr[i].panel_pnp_id.table_size);
 		}
 	}
 
 	if (ptrs->panel_name.table_size) {
-		printf("\tPanel name offset: %d\n",
-		       ptrs->panel_name.offset);
-		printf("\tPanel name table size: %d\n",
-		       ptrs->panel_name.table_size);
+		field(1, "Panel name offset", "%d", ptrs->panel_name.offset);
+		field(1, "Panel name table size", "%d", ptrs->panel_name.table_size);
 	}
 }
 
@@ -1722,10 +1716,10 @@ print_detail_timing_data(const struct bdb_edid_dtd *dvo_timing)
 				 dvo_timing->hsync_pulse_width_lo);
 	total = display +
 		((dvo_timing->hblank_hi << 8) | dvo_timing->hblank_lo);
-	printf("\t\t\thdisplay: %d\n", display);
-	printf("\t\t\thsync [%d, %d] %s\n", sync_start, sync_end,
-	       dvo_timing->hsync_positive ? "+sync" : "-sync");
-	printf("\t\t\thtotal: %d\n", total);
+	field(3, "hdisplay", "%d", display);
+	field(3, "hsync", "[%d, %d] %s",
+	      sync_start, sync_end, dvo_timing->hsync_positive ? "+sync" : "-sync");
+	field(3, "htotal", "%d", total);
 
 	display = (dvo_timing->vactive_hi << 8) | dvo_timing->vactive_lo;
 	sync_start = display + ((dvo_timing->vsync_off_hi << 8) |
@@ -1734,12 +1728,12 @@ print_detail_timing_data(const struct bdb_edid_dtd *dvo_timing)
 				 dvo_timing->vsync_pulse_width_lo);
 	total = display +
 		((dvo_timing->vblank_hi << 8) | dvo_timing->vblank_lo);
-	printf("\t\t\tvdisplay: %d\n", display);
-	printf("\t\t\tvsync [%d, %d] %s\n", sync_start, sync_end,
-	       dvo_timing->vsync_positive ? "+sync" : "-sync");
-	printf("\t\t\tvtotal: %d\n", total);
+	field(3, "vdisplay", "%d", display);
+	field(3, "vsync", "[%d, %d] %s",
+	      sync_start, sync_end, dvo_timing->vsync_positive ? "+sync" : "-sync");
+	field(3, "vtotal", "%d", total);
 
-	printf("\t\t\tclock: %d\n", dvo_timing->clock * 10);
+	field(3, "clock", "%d", dvo_timing->clock * 10);
 }
 
 static char *decode_pnp_id(u16 mfg_name, char str[4])
@@ -1758,12 +1752,11 @@ static void dump_pnp_id(const struct bdb_edid_pnp_id *pnp_id)
 {
 	char mfg[4];
 
-	printf("\t\t\tMfg name: %s (0x%x)\n",
-	       decode_pnp_id(pnp_id->mfg_name, mfg), pnp_id->mfg_name);
-	printf("\t\t\tProduct code: %u\n", pnp_id->product_code);
-	printf("\t\t\tSerial: %u\n", pnp_id->serial);
-	printf("\t\t\tMfg week: %d\n", pnp_id->mfg_week);
-	printf("\t\t\tMfg year: %d\n", 1990 + pnp_id->mfg_year);
+	field(3, "Mfg name", "%s (0x%x)", decode_pnp_id(pnp_id->mfg_name, mfg), pnp_id->mfg_name);
+	field(3, "Product code", "%u", pnp_id->product_code);
+	field(3, "Serial", "%u", pnp_id->serial);
+	field(3, "Mfg week", "%d", pnp_id->mfg_week);
+	field(3, "Mfg year", "%d", 1990 + pnp_id->mfg_year);
 }
 
 static void dump_lfp_data(struct context *context,
@@ -1792,71 +1785,63 @@ static void dump_lfp_data(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
-		printf("\t\tResolution: %dx%d\n",
-		       fp_timing->x_res, fp_timing->y_res);
-		printf("\t\tFP timing data:\n");
-		printf("\t\t\tLVDS: 0x%08lx\n",
-		       (unsigned long)fp_timing->lvds_reg_val);
-		printf("\t\t\tPP_ON_DELAYS: 0x%08lx\n",
-		       (unsigned long)fp_timing->pp_on_reg_val);
-		printf("\t\t\tPP_OFF_DELAYS: 0x%08lx\n",
-		       (unsigned long)fp_timing->pp_off_reg_val);
-		printf("\t\t\tPP_DIVISOR: 0x%08lx\n",
-		       (unsigned long)fp_timing->pp_cycle_reg_val);
-		printf("\t\t\tPFIT: 0x%08lx\n",
-		       (unsigned long)fp_timing->pfit_reg_val);
-
-		printf("\t\tDVO timing:\n");
+		heading(1, "Panel %d%s", i, panel_str(context, i));
+		field(2, "Resolution", "%dx%d", fp_timing->x_res, fp_timing->y_res);
+		heading(2, "FP timing data");
+		field(3, "LVDS", "0x%08lx", (unsigned long)fp_timing->lvds_reg_val);
+		field(3, "PP_ON_DELAYS", "0x%08lx", (unsigned long)fp_timing->pp_on_reg_val);
+		field(3, "PP_OFF_DELAYS", "0x%08lx", (unsigned long)fp_timing->pp_off_reg_val);
+		field(3, "PP_DIVISOR", "0x%08lx", (unsigned long)fp_timing->pp_cycle_reg_val);
+		field(3, "PFIT", "0x%08lx", (unsigned long)fp_timing->pfit_reg_val);
+
+		heading(2, "DVO timing");
 		print_detail_timing_data(dvo_timing);
 
-		printf("\t\tPnP ID:\n");
+		heading(2, "PnP ID");
 		dump_pnp_id(pnp_id);
 
 		if (!ptrs->panel_name.table_size)
 			continue;
 
-		printf("\t\tPanel name: %.*s\n",
-		       (int)sizeof(tail->panel_name[0].name), tail->panel_name[i].name);
+		field(2, "Panel name", "%.*s",
+		      (int)sizeof(tail->panel_name[0].name), tail->panel_name[i].name);
 
 		if (context->bdb->version < 187)
 			continue;
 
-		printf("\t\tScaling enable: %s\n",
-		       YESNO(panel_bool(tail->scaling_enable, i)));
+		field(2, "Scaling enable", "%s", YESNO(panel_bool(tail->scaling_enable, i)));
 
 		if (context->bdb->version < 188)
 			continue;
 
-		printf("\t\tSeamless DRRS min refresh rate: %d\n",
-		       tail->seamless_drrs_min_refresh_rate[i]);
+		field(2, "Seamless DRRS min refresh rate", "%d",
+		      tail->seamless_drrs_min_refresh_rate[i]);
 
 		if (context->bdb->version < 208)
 			continue;
 
-		printf("\t\tPixel overlap count: %d\n",
-		       tail->pixel_overlap_count[i]);
+		field(2, "Pixel overlap count", "%d", tail->pixel_overlap_count[i]);
 
 		if (context->bdb->version < 227)
 			continue;
 
-		printf("\t\tBlack border:\n");
-		printf("\t\t\tTop: %d\n", tail->black_border[i].top);
-		printf("\t\t\tBottom: %d\n", tail->black_border[i].bottom);
-		printf("\t\t\tLeft: %d\n", tail->black_border[i].left);
-		printf("\t\t\tRight: %d\n", tail->black_border[i].right);
+		heading(2, "Black border");
+		field(3, "Top", "%d", tail->black_border[i].top);
+		field(3, "Bottom", "%d", tail->black_border[i].bottom);
+		field(3, "Left", "%d", tail->black_border[i].left);
+		field(3, "Right", "%d", tail->black_border[i].right);
 
 		if (context->bdb->version < 231)
 			continue;
 
-		printf("\t\tDual LFP port sync enable: %s\n",
-		       YESNO(panel_bool(tail->dual_lfp_port_sync_enable, i)));
+		field(2, "Dual LFP port sync enable", "%s",
+		      YESNO(panel_bool(tail->dual_lfp_port_sync_enable, i)));
 
 		if (context->bdb->version < 245)
 			continue;
 
-		printf("\t\tGPU dithering for banding artifacts: %s\n",
-		       YESNO(panel_bool(tail->gpu_dithering_for_banding_artifacts, i)));
+		field(2, "GPU dithering for banding artifacts", "%s",
+		      YESNO(panel_bool(tail->gpu_dithering_for_banding_artifacts, i)));
 	}
 
 	free(ptrs_block);
@@ -1879,108 +1864,70 @@ static void dump_driver_feature(struct context *context,
 {
 	const struct bdb_driver_features *feature = block_data(block);
 
-	printf("\tUse 00000110h ID for Primary LFP: %s\n",
-	       YESNO(feature->primary_lfp_id));
-	printf("\tEnable Sprite in Clone Mode: %s\n",
-	       YESNO(feature->sprite_in_clone));
-	printf("\tDriver INT 15h hook: %s\n",
-	       YESNO(feature->int15h_hook));
-	printf("\tDual View Zoom: %s\n",
-	       YESNO(feature->dual_view_zoom));
-	printf("\tHot Plug DVO: %s\n",
-	       YESNO(feature->hotplug_dvo));
-	printf("\tAllow display switching when in Full Screen DOS: %s\n",
-	       YESNO(feature->allow_display_switch_dos));
-	printf("\tAllow display switching when DVD active: %s\n",
-	       YESNO(feature->allow_display_switch_dvd));
-	printf("\tBoot Device Algorithm: %s\n",
-	       default_algorithm(feature->boot_dev_algorithm));
-
-	printf("\tBoot Mode X: %u\n", feature->boot_mode_x);
-	printf("\tBoot Mode Y: %u\n", feature->boot_mode_y);
-	printf("\tBoot Mode Bpp: %u\n", feature->boot_mode_bpp);
-	printf("\tBoot Mode Refresh: %u\n", feature->boot_mode_refresh);
-
-	printf("\tEnable LFP as primary: %s\n",
-	       YESNO(feature->enable_lfp_primary));
-	printf("\tSelective Mode Pruning: %s\n",
-	       YESNO(feature->selective_mode_pruning));
-	printf("\tDual-Frequency Graphics Technology: %s\n",
-	       YESNO(feature->dual_frequency));
-	printf("\tDefault Render Clock Frequency: %s\n",
-	       feature->render_clock_freq ? "low" : "high");
-	printf("\tNT 4.0 Dual Display Clone Support: %s\n",
-	       YESNO(feature->nt_clone_support));
-	printf("\tDefault Power Scheme user interface: %s\n",
-	       feature->power_scheme_ui ? "3rd party" : "CUI");
-	printf("\tSprite Display Assignment when Overlay is Active in Clone Mode: %s\n",
-	       feature->sprite_display_assign ? "primary" : "secondary");
-	printf("\tDisplay Maintain Aspect Scaling via CUI: %s\n",
-	       YESNO(feature->cui_aspect_scaling));
-	printf("\tPreserve Aspect Ratio: %s\n",
-	       YESNO(feature->preserve_aspect_ratio));
-	printf("\tEnable SDVO device power down: %s\n",
-	       YESNO(feature->sdvo_device_power_down));
-	printf("\tCRT hotplug: %s\n", YESNO(feature->crt_hotplug));
-
-	printf("\tLVDS config: %s (0x%x)\n",
-	       to_str(lvds_config_str, feature->lvds_config), feature->lvds_config);
-	printf("\tTV hotplug: %s\n",
-	       YESNO(feature->tv_hotplug));
-
-	printf("\tDisplay subsystem enable: %s\n",
-	       YESNO(feature->display_subsystem_enable));
-	printf("\tEmbedded platform: %s\n",
-	       YESNO(feature->embedded_platform));
-	printf("\tDefine Display statically: %s\n",
-	       YESNO(feature->static_display));
-
-	printf("\tLegacy CRT max X: %d\n", feature->legacy_crt_max_x);
-	printf("\tLegacy CRT max Y: %d\n", feature->legacy_crt_max_y);
-	printf("\tLegacy CRT max refresh: %d\n",
-	       feature->legacy_crt_max_refresh);
-
-	printf("\tInternal source termination for HDMI: %s\n",
-	       YESNO(feature->hdmi_termination));
-	printf("\tCEA 861-D HDMI support: %s\n",
-	       YESNO(feature->cea861d_hdmi_support));
-	printf("\tSelf refresh enable: %s\n",
-	       YESNO(feature->self_refresh_enable));
-
-	printf("\tCustom VBT number: 0x%x\n", feature->custom_vbt_version);
-
-	printf("\tPC Features field validity: %s\n",
-	       YESNO(feature->pc_feature_valid));
-	printf("\tHpd Wake: %s\n",
-	       YESNO(feature->hpd_wake));
-	printf("\tAssertive Display Technology (ADT): %s\n",
-	       YESNO(feature->adt_enabled));
-	printf("\tDynamic Media Refresh Rate Switching (DMRRS): %s\n",
-	       YESNO(feature->dmrrs_enabled));
-	printf("\tDynamic Frames Per Second (DFPS): %s\n",
-	       YESNO(feature->dfps_enabled));
-	printf("\tIntermediate Pixel Storage (IPS): %s\n",
-	       YESNO(feature->ips_enabled));
-	printf("\tPanel Self Refresh (PSR): %s\n",
-	       YESNO(feature->psr_enabled));
-	printf("\tTurbo Boost Technology: %s\n",
-	       YESNO(feature->tbt_enabled));
-	printf("\tGraphics Power Management (GPMT): %s\n",
-	       YESNO(feature->gpmt_enabled));
-	printf("\tGraphics Render Standby (RS): %s\n",
-	       YESNO(feature->grs_enabled));
-	printf("\tDynamic Refresh Rate Switching (DRRS): %s\n",
-	       YESNO(feature->drrs_enabled));
-	printf("\tAutomatic Display Brightness (ADB): %s\n",
-	       YESNO(feature->adb_enabled));
-	printf("\tDxgkDDI Backlight Control (DxgkDdiBLC): %s\n",
-	       YESNO(feature->bltclt_enabled));
-	printf("\tDisplay Power Saving Technology (DPST): %s\n",
-	       YESNO(feature->dpst_enabled));
-	printf("\tSmart 2D Display Technology (S2DDT): %s\n",
-	       YESNO(feature->s2ddt_enabled));
-	printf("\tRapid Memory Power Management (RMPM): %s\n",
-	       YESNO(feature->rmpm_enabled));
+	field(1, "Use 00000110h ID for Primary LFP", "%s", YESNO(feature->primary_lfp_id));
+	field(1, "Enable Sprite in Clone Mode", "%s", YESNO(feature->sprite_in_clone));
+	field(1, "Driver INT 15h hook", "%s", YESNO(feature->int15h_hook));
+	field(1, "Dual View Zoom", "%s", YESNO(feature->dual_view_zoom));
+	field(1, "Hot Plug DVO", "%s", YESNO(feature->hotplug_dvo));
+	field(1, "Allow display switching when in Full Screen DOS", "%s",
+	      YESNO(feature->allow_display_switch_dos));
+	field(1, "Allow display switching when DVD active", "%s",
+	      YESNO(feature->allow_display_switch_dvd));
+	field(1, "Boot Device Algorithm", "%s", default_algorithm(feature->boot_dev_algorithm));
+
+	field(1, "Boot Mode X", "%u", feature->boot_mode_x);
+	field(1, "Boot Mode Y", "%u", feature->boot_mode_y);
+	field(1, "Boot Mode Bpp", "%u", feature->boot_mode_bpp);
+	field(1, "Boot Mode Refresh", "%u", feature->boot_mode_refresh);
+
+	field(1, "Enable LFP as primary", "%s", YESNO(feature->enable_lfp_primary));
+	field(1, "Selective Mode Pruning", "%s", YESNO(feature->selective_mode_pruning));
+	field(1, "Dual-Frequency Graphics Technology", "%s", YESNO(feature->dual_frequency));
+	field(1, "Default Render Clock Frequency", "%s", feature->render_clock_freq ? "low" : "high");
+	field(1, "NT 4.0 Dual Display Clone Support", "%s", YESNO(feature->nt_clone_support));
+	field(1, "Default Power Scheme user interface", "%s",
+	      feature->power_scheme_ui ? "3rd party" : "CUI");
+	field(1, "Sprite Display Assignment when Overlay is Active in Clone Mode", "%s",
+	      feature->sprite_display_assign ? "primary" : "secondary");
+	field(1, "Display Maintain Aspect Scaling via CUI", "%s", YESNO(feature->cui_aspect_scaling));
+	field(1, "Preserve Aspect Ratio", "%s", YESNO(feature->preserve_aspect_ratio));
+	field(1, "Enable SDVO device power down", "%s", YESNO(feature->sdvo_device_power_down));
+	field(1, "CRT hotplug", "%s", YESNO(feature->crt_hotplug));
+
+	field(1, "LVDS config", "%s (0x%x)",
+	      to_str(lvds_config_str, feature->lvds_config), feature->lvds_config);
+	field(1, "TV hotplug", "%s", YESNO(feature->tv_hotplug));
+
+	field(1, "Display subsystem enable", "%s", YESNO(feature->display_subsystem_enable));
+	field(1, "Embedded platform", "%s", YESNO(feature->embedded_platform));
+	field(1, "Define Display statically", "%s", YESNO(feature->static_display));
+
+	field(1, "Legacy CRT max X", "%d", feature->legacy_crt_max_x);
+	field(1, "Legacy CRT max Y", "%d", feature->legacy_crt_max_y);
+	field(1, "Legacy CRT max refresh", "%d", feature->legacy_crt_max_refresh);
+
+	field(1, "Internal source termination for HDMI", "%s", YESNO(feature->hdmi_termination));
+	field(1, "CEA 861-D HDMI support", "%s", YESNO(feature->cea861d_hdmi_support));
+	field(1, "Self refresh enable", "%s", YESNO(feature->self_refresh_enable));
+
+	field(1, "Custom VBT number", "0x%x", feature->custom_vbt_version);
+
+	field(1, "PC Features field validity", "%s", YESNO(feature->pc_feature_valid));
+	field(1, "Hpd Wake", "%s", YESNO(feature->hpd_wake));
+	field(1, "Assertive Display Technology (ADT)", "%s", YESNO(feature->adt_enabled));
+	field(1, "Dynamic Media Refresh Rate Switching (DMRRS)", "%s", YESNO(feature->dmrrs_enabled));
+	field(1, "Dynamic Frames Per Second (DFPS)", "%s", YESNO(feature->dfps_enabled));
+	field(1, "Intermediate Pixel Storage (IPS)", "%s", YESNO(feature->ips_enabled));
+	field(1, "Panel Self Refresh (PSR)", "%s", YESNO(feature->psr_enabled));
+	field(1, "Turbo Boost Technology", "%s", YESNO(feature->tbt_enabled));
+	field(1, "Graphics Power Management (GPMT)", "%s", YESNO(feature->gpmt_enabled));
+	field(1, "Graphics Render Standby (RS)", "%s", YESNO(feature->grs_enabled));
+	field(1, "Dynamic Refresh Rate Switching (DRRS)", "%s", YESNO(feature->drrs_enabled));
+	field(1, "Automatic Display Brightness (ADB)", "%s", YESNO(feature->adb_enabled));
+	field(1, "DxgkDDI Backlight Control (DxgkDdiBLC)", "%s", YESNO(feature->bltclt_enabled));
+	field(1, "Display Power Saving Technology (DPST)", "%s", YESNO(feature->dpst_enabled));
+	field(1, "Smart 2D Display Technology (S2DDT)", "%s", YESNO(feature->s2ddt_enabled));
+	field(1, "Rapid Memory Power Management (RMPM)", "%s", YESNO(feature->rmpm_enabled));
 }
 
 static void dump_driver_persistence(struct context *context,
@@ -1988,27 +1935,25 @@ static void dump_driver_persistence(struct context *context,
 {
 	const struct bdb_driver_persistence *persistence = block_data(block);
 
-	printf("\tDocking persistent algorithm: %s\n",
-	       default_algorithm(persistence->docking_persistent_algorithm));
-	printf("\tDVO hotplug persistent on mode: %s\n",
-	       YESNO(persistence->dvo_hotplug_persistent_on_mode));
-	printf("\tEDID persistent on mode: %s\n",
-	       YESNO(persistence->edid_persistent_on_mode));
-	printf("\tHotkey persistent on mode: %s\n",
-	       YESNO(persistence->hotkey_persistent_on_mode));
-	printf("\tHotkey persistent on restore pipe: %s\n",
-	       YESNO(persistence->hotkey_persistent_on_restore_pipe));
-	printf("\tHotkey persistent on refresh rate: %s\n",
-	       YESNO(persistence->hotkey_persistent_on_refresh_rate));
-	printf("\tHotkey persistent on MDS/Twin: %s\n",
-	       YESNO(persistence->hotkey_persistent_on_mds_twin));
-	printf("\tPower management persistent algorithm: %s\n",
-	       default_algorithm(persistence->power_management_persistent_algorithm));
-	printf("\tLid switch persistent algorithm: %s\n",
-	       default_algorithm(persistence->lid_switch_persistent_algorithm));
-	printf("\tHotkey persisentt algorithm: %s\n",
-	       default_algorithm(persistence->hotkey_persistent_algorithm));
-	printf("\tPersistent max config: %d\n", persistence->persistent_max_config);
+	field(1, "Docking persistent algorithm", "%s",
+	      default_algorithm(persistence->docking_persistent_algorithm));
+	field(1, "DVO hotplug persistent on mode", "%s",
+	      YESNO(persistence->dvo_hotplug_persistent_on_mode));
+	field(1, "EDID persistent on mode", "%s", YESNO(persistence->edid_persistent_on_mode));
+	field(1, "Hotkey persistent on mode", "%s", YESNO(persistence->hotkey_persistent_on_mode));
+	field(1, "Hotkey persistent on restore pipe", "%s",
+	      YESNO(persistence->hotkey_persistent_on_restore_pipe));
+	field(1, "Hotkey persistent on refresh rate", "%s",
+	      YESNO(persistence->hotkey_persistent_on_refresh_rate));
+	field(1, "Hotkey persistent on MDS/Twin", "%s",
+	      YESNO(persistence->hotkey_persistent_on_mds_twin));
+	field(1, "Power management persistent algorithm", "%s",
+	      default_algorithm(persistence->power_management_persistent_algorithm));
+	field(1, "Lid switch persistent algorithm", "%s",
+	      default_algorithm(persistence->lid_switch_persistent_algorithm));
+	field(1, "Hotkey persisentt algorithm", "%s",
+	      default_algorithm(persistence->hotkey_persistent_algorithm));
+	field(1, "Persistent max config", "%d", persistence->persistent_max_config);
 }
 
 static void dump_dot_clock_override_entry_gen2(const struct dot_clock_override_entry_gen2 *t,
@@ -2031,20 +1976,19 @@ static void dump_dot_clock_override_entry_gen2(const struct dot_clock_override_e
 
 	p = p1 * p2;
 
-	printf("\t\t\tDotclock: %d kHz\n", t->dotclock);
+	field(3, "Dotclock", "%d kHz", t->dotclock);
 
 	if (!t->dotclock)
 		return;
 
-	printf("\t\t\tCalculated dotclock: %d kHz\n",
-	       n && p ? DIV_ROUND_CLOSEST(ref * m, n * p) : 0);
-	printf("\t\t\tN: %d\n", n);
-	printf("\t\t\tM1: %d\n", m1);
-	printf("\t\t\tM2: %d\n", m2);
-	printf("\t\t\tM: %d\n", m);
-	printf("\t\t\tP1: %d\n", p1);
-	printf("\t\t\tP2: %d\n", p2);
-	printf("\t\t\tP: %d\n", p);
+	field(3, "Calculated dotclock", "%d kHz", n && p ? DIV_ROUND_CLOSEST(ref * m, n * p) : 0);
+	field(3, "N", "%d", n);
+	field(3, "M1", "%d", m1);
+	field(3, "M2", "%d", m2);
+	field(3, "M", "%d", m);
+	field(3, "P1", "%d", p1);
+	field(3, "P2", "%d", p2);
+	field(3, "P", "%d", p);
 }
 
 static void dump_dot_clock_override_alm(struct context *context,
@@ -2056,7 +2000,7 @@ static void dump_dot_clock_override_alm(struct context *context,
 	for (int i = 0; i < count; i++) {
 		const struct dot_clock_override_entry_gen2 *t = &b->t[i];
 
-		printf("\t\tEntry #%d:\n", i + 1);
+		heading(2, "Entry #%d", i + 1);
 		dump_dot_clock_override_entry_gen2(t, false);
 	}
 }
@@ -2072,25 +2016,24 @@ static void dump_dot_clock_override_entry_gen3(const struct dot_clock_override_e
 	int p2 = t->p2;
 	int p = p1 * p2;
 
-	printf("\t\t\tDotclock: %d kHz\n", t->dotclock);
+	field(3, "Dotclock", "%d kHz", t->dotclock);
 
 	if (!t->dotclock)
 		return;
 
-	printf("\t\t\tCalculated dotclock: %d kHz\n",
-	       n && p ? DIV_ROUND_CLOSEST(ref * m, n * p) : 0);
-	printf("\t\t\tN: %d\n", n);
-	printf("\t\t\tM1: %d\n", m1);
-	printf("\t\t\tM2: %d\n", m2);
-	printf("\t\t\tP1: %d\n", p1);
-	printf("\t\t\tP2: %d\n", p2);
+	field(3, "Calculated dotclock", "%d kHz", n && p ? DIV_ROUND_CLOSEST(ref * m, n * p) : 0);
+	field(3, "N", "%d", n);
+	field(3, "M1", "%d", m1);
+	field(3, "M2", "%d", m2);
+	field(3, "P1", "%d", p1);
+	field(3, "P2", "%d", p2);
 }
 
 static void _dump_dot_clock_override(const struct bdb_dot_clock_override *d,
 				     int count, bool is_lvds)
 {
-	printf("\t\tRow size: %d\n", d->row_size);
-	printf("\t\tNum rows: %d\n", d->num_rows);
+	field(2, "Row size", "%d", d->row_size);
+	field(2, "Num rows", "%d", d->num_rows);
 
 	for (int i = 0; i < count; i++) {
 		const struct dot_clock_override_entry_gen2 *t_gen2 =
@@ -2098,7 +2041,7 @@ static void _dump_dot_clock_override(const struct bdb_dot_clock_override *d,
 		const struct dot_clock_override_entry_gen3 *t_gen3 =
 			(const void *)d->table + i * d->row_size;
 
-		printf("\t\tEntry #%d:\n", i + 1);
+		heading(2, "Entry #%d", i + 1);
 
 		switch (d->row_size) {
 		case 9:
@@ -2108,7 +2051,7 @@ static void _dump_dot_clock_override(const struct bdb_dot_clock_override *d,
 			dump_dot_clock_override_entry_gen2(t_gen2, is_lvds);
 			break;
 		default:
-			printf("\t\t\tDotclock: %d kHz\n", t_gen3->dotclock);
+			field(3, "Dotclock", "%d kHz", t_gen3->dotclock);
 			break;
 		}
 	}
@@ -2123,7 +2066,7 @@ static void dump_dot_clock_override(struct context *context,
 	int count;
 
 	count = min((int)(end - start) / d->row_size, (int)d->num_rows);
-	printf("\tNormal:\n");
+	heading(1, "Normal");
 	_dump_dot_clock_override(d, count, false);
 
 	d = (const void *)d->table + count * d->row_size;
@@ -2133,7 +2076,7 @@ static void dump_dot_clock_override(struct context *context,
 	start = d->table;
 
 	count = min((int)(end - start) / d->row_size, (int)d->num_rows);
-	printf("\tLVDS:\n");
+	heading(1, "LVDS");
 	_dump_dot_clock_override(d, count, true);
 }
 
@@ -2148,10 +2091,11 @@ static void dump_display_select_old(struct context *context,
 
 		offset += sizeof(*t) + t->num_entries * t->entry_size;
 
-		printf("\tToggle list #%d\n", n+1);
+		heading(1, "Toggle list #%d", n+1);
 
-		printf("\t\tNum entries: %d\n", t->num_entries);
-		printf("\t\tEntry size: %d\n\n", t->entry_size);
+		field(2, "Num entries", "%d", t->num_entries);
+		field(2, "Entry size", "%d", t->entry_size);
+		printf("\n");
 
 		if (sizeof(t->list[0]) != t->entry_size) {
 			printf("\t\tstruct doesn't match (expected %zu, got %u), skipping\n",
@@ -2160,15 +2104,14 @@ static void dump_display_select_old(struct context *context,
 		}
 
 		for (int i = 0; i < t->num_entries; i++) {
-			printf("\t\tEntry #%d:\n", i + 1);
-			printf("\t\t\tDisplay select pipe A: %s (0x%02x)\n",
-			       child_device_handle(context, t->list[i].display_select_pipe_a),
-			       t->list[i].display_select_pipe_a);
-			printf("\t\t\tDisplay select pipe B: %s (0x%02x)\n",
-			       child_device_handle(context, t->list[i].display_select_pipe_b),
-			       t->list[i].display_select_pipe_b);
-			printf("\t\t\tCapabilities: 0x%02x\n",
-			       t->list[i].caps);
+			heading(2, "Entry #%d", i + 1);
+			field(3, "Display select pipe A", "%s (0x%02x)",
+			      child_device_handle(context, t->list[i].display_select_pipe_a),
+			      t->list[i].display_select_pipe_a);
+			field(3, "Display select pipe B", "%s (0x%02x)",
+			      child_device_handle(context, t->list[i].display_select_pipe_b),
+			      t->list[i].display_select_pipe_b);
+			field(3, "Capabilities", "0x%02x", t->list[i].caps);
 		}
 	}
 }
@@ -2184,10 +2127,11 @@ static void dump_display_select_ivb(struct context *context,
 
 		offset += sizeof(*t) + t->num_entries * t->entry_size;
 
-		printf("\tToggle list #%d\n", n+1);
+		heading(1, "Toggle list #%d", n+1);
 
-		printf("\t\tNum entries: %d\n", t->num_entries);
-		printf("\t\tEntry size: %d\n\n", t->entry_size);
+		field(2, "Num entries", "%d", t->num_entries);
+		field(2, "Entry size", "%d", t->entry_size);
+		printf("\n");
 
 		if (sizeof(t->list[0]) != t->entry_size) {
 			printf("\t\tstruct doesn't match (expected %zu, got %u), skipping\n",
@@ -2196,10 +2140,10 @@ static void dump_display_select_ivb(struct context *context,
 		}
 
 		for (int i = 0; i < t->num_entries; i++) {
-			printf("\t\tEntry #%d:\n", i + 1);
-			printf("\t\t\tDisplay select: %s (0x%02x)\n",
-			       child_device_handle(context, t->list[i].display_select),
-			       t->list[i].display_select);
+			heading(2, "Entry #%d", i + 1);
+			field(3, "Display select", "%s (0x%02x)",
+			      child_device_handle(context, t->list[i].display_select),
+			      t->list[i].display_select);
 		}
 	}
 }
@@ -2215,10 +2159,11 @@ static void dump_display_select_hsw(struct context *context,
 
 		offset += sizeof(*t) + t->num_entries * t->entry_size;
 
-		printf("\tToggle list #%d\n", n+1);
+		heading(1, "Toggle list #%d", n+1);
 
-		printf("\t\tNum entries: %d\n", t->num_entries);
-		printf("\t\tEntry size: %d\n\n", t->entry_size);
+		field(2, "Num entries", "%d", t->num_entries);
+		field(2, "Entry size", "%d", t->entry_size);
+		printf("\n");
 
 		if (sizeof(t->list[0]) != t->entry_size) {
 			printf("\t\tstruct doesn't match (expected %zu, got %u), skipping\n",
@@ -2227,10 +2172,10 @@ static void dump_display_select_hsw(struct context *context,
 		}
 
 		for (int i = 0; i < t->num_entries; i++) {
-			printf("\t\tEntry #%d:\n", i + 1);
-			printf("\t\t\tDisplay select: %s (0x%04x)\n",
-			       child_device_handle(context, t->list[i].display_select),
-			       t->list[i].display_select);
+			heading(2, "Entry #%d", i + 1);
+			field(3, "Display select", "%s (0x%04x)",
+			      child_device_handle(context, t->list[i].display_select),
+			      t->list[i].display_select);
 		}
 	}
 }
@@ -2240,8 +2185,9 @@ static void dump_display_remove_old(struct context *context,
 {
 	const struct bdb_display_remove_old *r = block_data(block);
 
-	printf("\tNum entries: %d\n", r->num_entries);
-	printf("\tEntry size: %d\n\n", r->entry_size);
+	field(1, "Num entries", "%d", r->num_entries);
+	field(1, "Entry size", "%d", r->entry_size);
+	printf("\n");
 
 	if (sizeof(r->table[0]) != r->entry_size) {
 		printf("\t\tstruct doesn't match (expected %zu, got %u), skipping\n",
@@ -2250,14 +2196,14 @@ static void dump_display_remove_old(struct context *context,
 	}
 
 	for (int i = 0; i < r->num_entries; i++) {
-		printf("\tEntry #%d:\n", i + 1);
-
-		printf("\t\t\tDisplay select pipe A: %s (0x%02x)\n",
-		       child_device_handle(context, r->table[i].display_select_pipe_a),
-		       r->table[i].display_select_pipe_a);
-		printf("\t\t\tDisplay select pipe B: %s (0x%02x)\n",
-		       child_device_handle(context, r->table[i].display_select_pipe_b),
-		       r->table[i].display_select_pipe_b);
+		heading(1, "Entry #%d", i + 1);
+
+		field(3, "Display select pipe A", "%s (0x%02x)",
+		      child_device_handle(context, r->table[i].display_select_pipe_a),
+		      r->table[i].display_select_pipe_a);
+		field(3, "Display select pipe B", "%s (0x%02x)",
+		      child_device_handle(context, r->table[i].display_select_pipe_b),
+		      r->table[i].display_select_pipe_b);
 	}
 }
 
@@ -2266,8 +2212,9 @@ static void dump_display_remove_ivb(struct context *context,
 {
 	const struct bdb_display_remove_ivb *r = block_data(block);
 
-	printf("\tNum entries: %d\n", r->num_entries);
-	printf("\tEntry size: %d\n\n", r->entry_size);
+	field(1, "Num entries", "%d", r->num_entries);
+	field(1, "Entry size", "%d", r->entry_size);
+	printf("\n");
 
 	if (sizeof(r->table[0]) != r->entry_size) {
 		printf("\t\tstruct doesn't match (expected %zu, got %u), skipping\n",
@@ -2276,11 +2223,11 @@ static void dump_display_remove_ivb(struct context *context,
 	}
 
 	for (int i = 0; i < r->num_entries; i++) {
-		printf("\tEntry #%d:\n", i + 1);
+		heading(1, "Entry #%d", i + 1);
 
-		printf("\t\t\tDisplay select: %s (0x%02x)\n",
-		       child_device_handle(context, r->table[i].display_select),
-		       r->table[i].display_select);
+		field(3, "Display select", "%s (0x%02x)",
+		      child_device_handle(context, r->table[i].display_select),
+		      r->table[i].display_select);
 	}
 }
 
@@ -2289,8 +2236,9 @@ static void dump_display_remove_hsw(struct context *context,
 {
 	const struct bdb_display_remove_hsw *r = block_data(block);
 
-	printf("\tNum entries: %d\n", r->num_entries);
-	printf("\tEntry size: %d\n\n", r->entry_size);
+	field(1, "Num entries", "%d", r->num_entries);
+	field(1, "Entry size", "%d", r->entry_size);
+	printf("\n");
 
 	if (sizeof(r->table[0]) != r->entry_size) {
 		printf("\t\tstruct doesn't match (expected %zu, got %u), skipping\n",
@@ -2299,11 +2247,11 @@ static void dump_display_remove_hsw(struct context *context,
 	}
 
 	for (int i = 0; i < r->num_entries; i++) {
-		printf("\tEntry #%d:\n", i + 1);
+		heading(1, "Entry #%d", i + 1);
 
-		printf("\t\t\tDisplay select: %s (0x%04x)\n",
-		       child_device_handle(context, r->table[i].display_select),
-		       r->table[i].display_select);
+		field(3, "Display select", "%s (0x%04x)",
+		      child_device_handle(context, r->table[i].display_select),
+		      r->table[i].display_select);
 	}
 }
 
@@ -2312,13 +2260,12 @@ static void dump_driver_rotation(struct context *context,
 {
 	const struct bdb_driver_rotation *rot = block_data(block);
 
-	printf("\tRotation enable: %s (0x%x)\n", YESNO(rot->rotation_enable),
-	       rot->rotation_enable);
+	field(1, "Rotation enable", "%s (0x%x)", YESNO(rot->rotation_enable), rot->rotation_enable);
 
-	printf("\tRotation flags 1: 0x%02x\n", rot->rotation_flags_1);
-	printf("\tRotation flags 2: 0x%04x\n", rot->rotation_flags_2);
-	printf("\tRotation flags 3: 0x%08x\n", rot->rotation_flags_3);
-	printf("\tRotation flags 4: 0x%08x\n", rot->rotation_flags_4);
+	field(1, "Rotation flags 1", "0x%02x", rot->rotation_flags_1);
+	field(1, "Rotation flags 2", "0x%04x", rot->rotation_flags_2);
+	field(1, "Rotation flags 3", "0x%08x", rot->rotation_flags_3);
+	field(1, "Rotation flags 4", "0x%08x", rot->rotation_flags_4);
 }
 
 static void dump_oem_custom(struct context *context,
@@ -2326,31 +2273,29 @@ static void dump_oem_custom(struct context *context,
 {
 	const struct bdb_oem_custom *oem = block_data(block);
 
-	printf("\tNum entries: %d\n", oem->num_entries);
-	printf("\tEntry size: %d\n", oem->entry_size);
+	field(1, "Num entries", "%d", oem->num_entries);
+	field(1, "Entry size", "%d", oem->entry_size);
 
 	for (int i = 0; i < oem->num_entries; i++) {
 		const struct oem_mode *m = (const void *)&oem->modes[0] +
 			i * oem->entry_size;
 
-		printf("\tEntry #%d:\n", i+1);
-		printf("\t\tEnable in GOP: %s\n", YESNO(m->enable_in_gop));
-		printf("\t\tEnable in OS: %s\n", YESNO(m->enable_in_os));
-		printf("\t\tEnable in VBIOS: %s\n", YESNO(m->enable_in_vbios));
-		printf("\t\tResolution: %dx%d\n", m->x_res, m->y_res);
-		printf("\t\tDisplay flags: %s (0x%02x)\n",
-		       child_device_handle(context, m->display_flags),
-		       m->display_flags);
-		printf("\t\tColor depth: 0x%02x\n", m->color_depth);
-		printf("\t\tRefresh rate: %d\n", m->refresh_rate);
-
-		printf("\t\tDTD:\n");
+		heading(1, "Entry #%d", i+1);
+		field(2, "Enable in GOP", "%s", YESNO(m->enable_in_gop));
+		field(2, "Enable in OS", "%s", YESNO(m->enable_in_os));
+		field(2, "Enable in VBIOS", "%s", YESNO(m->enable_in_vbios));
+		field(2, "Resolution", "%dx%d", m->x_res, m->y_res);
+		field(2, "Display flags", "%s (0x%02x)",
+		      child_device_handle(context, m->display_flags), m->display_flags);
+		field(2, "Color depth", "0x%02x", m->color_depth);
+		field(2, "Refresh rate", "%d", m->refresh_rate);
+
+		heading(2, "DTD");
 		print_detail_timing_data(&m->dtd);
 
 		if (oem->entry_size >= 28)
-			printf("\t\tDisplay flags 2: %s (0x%04x)\n",
-			       child_device_handle(context, m->display_flags_2),
-			       m->display_flags_2);
+			field(2, "Display flags 2", "%s (0x%04x)",
+			      child_device_handle(context, m->display_flags_2), m->display_flags_2);
 	}
 }
 
@@ -2359,8 +2304,8 @@ static void dump_efp_list(struct context *context,
 {
 	const struct bdb_efp_list *list = block_data(block);
 
-	printf("\tEntry size: %d\n", list->entry_size);
-	printf("\tNum entries: %d\n", list->num_entries);
+	field(1, "Entry size", "%d", list->entry_size);
+	field(1, "Num entries", "%d", list->num_entries);
 
 	if (sizeof(list->efp[0]) != list->entry_size) {
 		printf("\tEFP struct sizes don't match (expected %zu, got %u), skipping\n",
@@ -2371,12 +2316,10 @@ static void dump_efp_list(struct context *context,
 	for (int i = 0; i < list->num_entries; i++) {
 		char mfg[4];
 
-		printf("\tEFP #%d:\n", i + 1);
-		printf("\t\tMfg name: %s (0x%x)\n",
-		       decode_pnp_id(list->efp[i].mfg_name, mfg),
-		       list->efp[i].mfg_name);
-		printf("\t\tProduct code: %u\n",
-		       list->efp[i].product_code);
+		heading(1, "EFP #%d", i + 1);
+		field(2, "Mfg name", "%s (0x%x)",
+		      decode_pnp_id(list->efp[i].mfg_name, mfg), list->efp[i].mfg_name);
+		field(2, "Product code", "%u", list->efp[i].product_code);
 	}
 }
 
@@ -2392,14 +2335,13 @@ static void dump_tv_options(struct context *context,
 {
 	const struct bdb_tv_options *tv = block_data(block);
 
-	printf("\tD connector support: %s\n",
-	       YESNO(tv->d_connector_support));
-	printf("\tAdd modes to avoid overscan issue: %s\n",
-	       YESNO(tv->add_modes_to_avoid_overscan_issue));
-	printf("\tUndescan/Overscan for HDTV via DVI: %s\n",
-	       to_str(underscan_overscan_str, tv->underscan_overscan_hdtv_dvi));
-	printf("\tUndescan/Overscan for HDTV via component: %s\n",
-	       to_str(underscan_overscan_str, tv->underscan_overscan_hdtv_component));
+	field(1, "D connector support", "%s", YESNO(tv->d_connector_support));
+	field(1, "Add modes to avoid overscan issue", "%s",
+	      YESNO(tv->add_modes_to_avoid_overscan_issue));
+	field(1, "Undescan/Overscan for HDTV via DVI", "%s",
+	      to_str(underscan_overscan_str, tv->underscan_overscan_hdtv_dvi));
+	field(1, "Undescan/Overscan for HDTV via component", "%s",
+	      to_str(underscan_overscan_str, tv->underscan_overscan_hdtv_component));
 }
 
 static const char * const edp_bpp_str[] = {
@@ -2430,101 +2372,95 @@ static void dump_edp(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
-		printf("\t\tPower Sequence: T1-T3 %d T8 %d T9 %d T10 %d T11-T12 %d\n",
-		       edp->power_seqs[i].t1_t3,
-		       edp->power_seqs[i].t8,
-		       edp->power_seqs[i].t9,
-		       edp->power_seqs[i].t10,
-		       edp->power_seqs[i].t11_t12);
+		field(2, "Power Sequence", "T1-T3 %d T8 %d T9 %d T10 %d T11-T12 %d",
+		      edp->power_seqs[i].t1_t3, edp->power_seqs[i].t8, edp->power_seqs[i].t9,
+		      edp->power_seqs[i].t10, edp->power_seqs[i].t11_t12);
 
 		bpp = panel_bits(edp->color_depth, i, 2);
 
-		printf("\t\tPanel color depth: %s (0x%x)\n",
-		       to_str(edp_bpp_str, bpp), bpp);
+		field(2, "Panel color depth", "%s (0x%x)", to_str(edp_bpp_str, bpp), bpp);
 
 		msa = panel_bits(edp->sdrrs_msa_timing_delay, i, 2);
-		printf("\t\teDP sDRRS MSA Delay: Lane %d\n", msa + 1);
-
-		printf("\t\tFast link params:\n");
-		printf("\t\t\trate: %s (0x%x)\n",
-		       to_str(edp_rate_str, edp->fast_link_params[i].rate),
-		       edp->fast_link_params[i].rate);
-
-		printf("\t\t\tlanes: X%d\n",
-		       edp->fast_link_params[i].lanes + 1);
-		printf("\t\t\tpre-emphasis: %s (0x%x)\n",
-		       to_str(dp_preemph_str, edp->fast_link_params[i].preemphasis),
-		       edp->fast_link_params[i].preemphasis);
-		printf("\t\t\tvswing: %s (0x%x)\n",
-		       to_str(dp_vswing_str, edp->fast_link_params[i].vswing),
-		       edp->fast_link_params[i].vswing);
+		field(2, "eDP sDRRS MSA Delay", "Lane %d", msa + 1);
+
+		heading(2, "Fast link params");
+		field(3, "rate", "%s (0x%x)",
+		      to_str(edp_rate_str, edp->fast_link_params[i].rate),
+		      edp->fast_link_params[i].rate);
+
+		field(3, "lanes", "X%d", edp->fast_link_params[i].lanes + 1);
+		field(3, "pre-emphasis", "%s (0x%x)",
+		      to_str(dp_preemph_str, edp->fast_link_params[i].preemphasis),
+		      edp->fast_link_params[i].preemphasis);
+		field(3, "vswing", "%s (0x%x)",
+		      to_str(dp_vswing_str, edp->fast_link_params[i].vswing),
+		      edp->fast_link_params[i].vswing);
 
 		if (context->bdb->version >= 162)
-			printf("\t\tStereo 3D feature: %s\n",
-			       YESNO(panel_bool(edp->edp_s3d_feature, i)));
+			field(2, "Stereo 3D feature", "%s",
+			      YESNO(panel_bool(edp->edp_s3d_feature, i)));
 
 		if (context->bdb->version >= 165)
-			printf("\t\tT3 optimization: %s\n",
-			       YESNO(panel_bool(edp->edp_t3_optimization, i)));
+			field(2, "T3 optimization", "%s",
+			      YESNO(panel_bool(edp->edp_t3_optimization, i)));
 
 		if (context->bdb->version >= 173) {
 			int val = panel_bits(edp->edp_vswing_preemph, i, 4);
 
-			printf("\t\tVswing/preemphasis table selection: %s (0x%x)\n",
-			       to_str(edp_preemph_str, val), val);
+			field(2, "Vswing/preemphasis table selection", "%s (0x%x)",
+			      to_str(edp_preemph_str, val), val);
 		}
 
 		if (context->bdb->version >= 182)
-			printf("\t\tFast link training: %s\n",
-			       YESNO(panel_bool(edp->fast_link_training, i)));
+			field(2, "Fast link training", "%s",
+			      YESNO(panel_bool(edp->fast_link_training, i)));
 
 		if (context->bdb->version >= 185)
-			printf("\t\tDPCD 600h write required: %s\n",
-			       YESNO(panel_bool(edp->dpcd_600h_write_required, i)));
-
-		if (context->bdb->version >= 186)
-			printf("\t\tPWM delays:\n"
-			       "\t\t\tPWM on to backlight enable: %d\n"
-			       "\t\t\tBacklight disable to PWM off: %d\n",
-			       edp->pwm_delays[i].pwm_on_to_backlight_enable,
-			       edp->pwm_delays[i].backlight_disable_to_pwm_off);
+			field(2, "DPCD 600h write required", "%s",
+			      YESNO(panel_bool(edp->dpcd_600h_write_required, i)));
+
+		if (context->bdb->version >= 186) {
+			heading(2, "PWM delays");
+			field(3, "PWM on to backlight enable", "%d",
+			      edp->pwm_delays[i].pwm_on_to_backlight_enable);
+			field(3, "Backlight disable to PWM off", "%d",
+			      edp->pwm_delays[i].backlight_disable_to_pwm_off);
+		}
 
 		if (context->bdb->version >= 199) {
-			printf("\t\tFull link params provided: %s\n",
-			       YESNO(panel_bool(edp->full_link_params_provided, i)));
-
-			printf("\t\tFull link params:\n");
-			printf("\t\t\tpre-emphasis: %s (0x%x)\n",
-			       to_str(dp_preemph_str, edp->full_link_params[i].preemphasis),
-			       edp->full_link_params[i].preemphasis);
-			printf("\t\t\tvswing: %s (0x%x)\n",
-			       to_str(dp_vswing_str, edp->full_link_params[i].vswing),
-			       edp->full_link_params[i].vswing);
+			field(2, "Full link params provided", "%s",
+			      YESNO(panel_bool(edp->full_link_params_provided, i)));
+
+			heading(2, "Full link params");
+			field(3, "pre-emphasis", "%s (0x%x)",
+			      to_str(dp_preemph_str, edp->full_link_params[i].preemphasis),
+			      edp->full_link_params[i].preemphasis);
+			field(3, "vswing", "%s (0x%x)",
+			      to_str(dp_vswing_str, edp->full_link_params[i].vswing),
+			      edp->full_link_params[i].vswing);
 		}
 
 		if (context->bdb->version >= 224) {
 			u16 rate = edp->edp_fast_link_training_rate[i];
 
-			printf("\t\teDP fast link training data rate: %g Gbps (0x%02x)\n",
-			       rate / 5000.0f, rate);
+			field(2, "eDP fast link training data rate", "%g Gbps (0x%02x)",
+			      rate / 5000.0f, rate);
 		}
 
 		if (context->bdb->version >= 244) {
 			u16 rate = edp->edp_max_port_link_rate[i];
 
-			printf("\t\teDP max port link rate: %g Gbps (0x%02x)\n",
-			       rate / 5000.0f, rate);
+			field(2, "eDP max port link rate", "%g Gbps (0x%02x)", rate / 5000.0f, rate);
 		}
 
 		if (context->bdb->version >= 251)
-			printf("\t\teDP DSC disable: %s\n",
-			       YESNO(panel_bool(edp->edp_dsc_disable, i)));
+			field(2, "eDP DSC disable", "%s", YESNO(panel_bool(edp->edp_dsc_disable, i)));
 
 		if (context->bdb->version >= 261)
-			printf("\t\teDP Joiner Enable: %s\n",
-			       YESNO(panel_bool(edp->pipe_joiner_enable, i)));
+			field(2, "eDP Joiner Enable", "%s",
+			      YESNO(panel_bool(edp->pipe_joiner_enable, i)));
 	}
 }
 
@@ -2534,7 +2470,7 @@ static void dump_efp_dtd(struct context *context,
 	const struct bdb_efp_dtd *efp = block_data(block);
 
 	for (int n = 0; n < ARRAY_SIZE(efp->dtd); n++) {
-		printf("\tEFP DTD #%d:\n", n + 1);
+		heading(1, "EFP DTD #%d", n + 1);
 		print_detail_timing_data(&efp->dtd[n]);
 	}
 }
@@ -2553,38 +2489,33 @@ static void dump_psr(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
-		printf("\t\tFull link: %s\n", YESNO(psr->full_link));
-		printf("\t\tRequire AUX to wakeup: %s\n", YESNO(psr->require_aux_to_wakeup));
+		field(2, "Full link", "%s", YESNO(psr->full_link));
+		field(2, "Require AUX to wakeup", "%s", YESNO(psr->require_aux_to_wakeup));
 
 		switch (psr->lines_to_wait) {
 		case 0:
 		case 1:
-			printf("\t\tLines to wait before link standby: %d\n",
-			       psr->lines_to_wait);
+			field(2, "Lines to wait before link standby", "%d", psr->lines_to_wait);
 			break;
 		case 2:
 		case 3:
-			printf("\t\tLines to wait before link standby: %d\n",
-			       1 << psr->lines_to_wait);
+			field(2, "Lines to wait before link standby", "%d", 1 << psr->lines_to_wait);
 			break;
 		default:
-			printf("\t\tLines to wait before link standby: (unknown) (0x%x)\n",
-			       psr->lines_to_wait);
+			field(2, "Lines to wait before link standby", "(unknown) (0x%x)",
+			      psr->lines_to_wait);
 			break;
 		}
 
-		printf("\t\tIdle frames to for PSR enable: %d\n",
-		       psr->idle_frames);
+		field(2, "Idle frames to for PSR enable", "%d", psr->idle_frames);
 
-		printf("\t\tTP1 wakeup time: %d usec (0x%x)\n",
-		       psr->tp1_wakeup_time * 100,
-		       psr->tp1_wakeup_time);
+		field(2, "TP1 wakeup time", "%d usec (0x%x)",
+		      psr->tp1_wakeup_time * 100, psr->tp1_wakeup_time);
 
-		printf("\t\tTP2/TP3 wakeup time: %d usec (0x%x)\n",
-		       psr->tp2_tp3_wakeup_time * 100,
-		       psr->tp2_tp3_wakeup_time);
+		field(2, "TP2/TP3 wakeup time", "%d usec (0x%x)",
+		      psr->tp2_tp3_wakeup_time * 100, psr->tp2_tp3_wakeup_time);
 
 		if (context->bdb->version >= 226) {
 			int index;
@@ -2592,8 +2523,8 @@ static void dump_psr(struct context *context,
 
 			index = panel_bits(psr2_tp_time, i, 2);
 
-			printf("\t\tPSR2 TP2/TP3 wakeup time: %d usec (0x%x)\n",
-			       psr2_tp_times[index], index);
+			field(2, "PSR2 TP2/TP3 wakeup time", "%d usec (0x%x)",
+			      psr2_tp_times[index], index);
 		}
 	}
 }
@@ -2604,30 +2535,24 @@ static void dump_lfp_power(struct context *context,
 	const struct bdb_lfp_power *lfp_block = block_data(block);
 	int i;
 
-	printf("\tALS enable: %s\n",
-	       YESNO(lfp_block->features.als_enable));
-	printf("\tDisplay LACE support: %s\n",
-	       YESNO(lfp_block->features.lace_support));
-	printf("\tDefault Display LACE enabled status: %s\n",
-	       YESNO(lfp_block->features.lace_enabled_status));
-	printf("\tPower conservation preference level: %d\n",
-	       lfp_block->features.power_conservation_pref);
-	printf("\tDPST support: %s\n",
-	       YESNO(lfp_block->features.dpst_support));
+	field(1, "ALS enable", "%s", YESNO(lfp_block->features.als_enable));
+	field(1, "Display LACE support", "%s", YESNO(lfp_block->features.lace_support));
+	field(1, "Default Display LACE enabled status", "%s",
+	      YESNO(lfp_block->features.lace_enabled_status));
+	field(1, "Power conservation preference level", "%d",
+	      lfp_block->features.power_conservation_pref);
+	field(1, "DPST support", "%s", YESNO(lfp_block->features.dpst_support));
 
 	for (i = 0; i < 5; i++) {
-		printf("\tALS entry #%d\n", i + 1);
-		printf("\t\tALS backlight adjust: %d\n",
-		       lfp_block->als[i].backlight_adjust);
-		printf("\t\tALS Lux: %d\n",
-		       lfp_block->als[i].lux);
+		heading(1, "ALS entry #%d", i + 1);
+		field(2, "ALS backlight adjust", "%d", lfp_block->als[i].backlight_adjust);
+		field(2, "ALS Lux", "%d", lfp_block->als[i].lux);
 	}
 
 	if (context->bdb->version < 210)
 		return;
 
-	printf("\tDisplay LACE aggressiveness profile: %d\n",
-	       lfp_block->lace_aggressiveness_profile);
+	field(1, "Display LACE aggressiveness profile", "%d", lfp_block->lace_aggressiveness_profile);
 
 	if (context->bdb->version < 228)
 		return;
@@ -2636,52 +2561,46 @@ static void dump_lfp_power(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
-
-		printf("\t\tDisplay Power Saving Technology (DPST): %s\n",
-		       YESNO(panel_bool(lfp_block->dpst, i)));
-		printf("\t\tPanel Self Refresh (PSR): %s\n",
-		       YESNO(panel_bool(lfp_block->psr, i)));
-		printf("\t\tDynamic Refresh Rate Switching (DRRS): %s\n",
-		       YESNO(panel_bool(lfp_block->drrs, i)));
-		printf("\t\tDisplay LACE support: %s\n",
-		       YESNO(panel_bool(lfp_block->lace_support, i)));
-		printf("\t\tAssertive Display Technology (ADT): %s\n",
-		       YESNO(panel_bool(lfp_block->adt, i)));
-		printf("\t\tDynamic Media Refresh Rate Switching (DMRRS): %s\n",
-		       YESNO(panel_bool(lfp_block->dmrrs, i)));
-		printf("\t\tAutomatic Display Brightness (ADB): %s\n",
-		       YESNO(panel_bool(lfp_block->adb, i)));
-		printf("\t\tDefault Display LACE enabled: %s\n",
-		       YESNO(panel_bool(lfp_block->lace_enabled_status, i)));
-		printf("\t\tLACE Aggressiveness: %d\n",
-		       lfp_block->aggressiveness[i].lace_aggressiveness);
-		printf("\t\tDPST Aggressiveness: %d\n",
-		       lfp_block->aggressiveness[i].dpst_aggressiveness);
+		heading(1, "Panel %d%s", i, panel_str(context, i));
+
+		field(2, "Display Power Saving Technology (DPST)", "%s",
+		      YESNO(panel_bool(lfp_block->dpst, i)));
+		field(2, "Panel Self Refresh (PSR)", "%s", YESNO(panel_bool(lfp_block->psr, i)));
+		field(2, "Dynamic Refresh Rate Switching (DRRS)", "%s",
+		      YESNO(panel_bool(lfp_block->drrs, i)));
+		field(2, "Display LACE support", "%s", YESNO(panel_bool(lfp_block->lace_support, i)));
+		field(2, "Assertive Display Technology (ADT)", "%s",
+		      YESNO(panel_bool(lfp_block->adt, i)));
+		field(2, "Dynamic Media Refresh Rate Switching (DMRRS)", "%s",
+		      YESNO(panel_bool(lfp_block->dmrrs, i)));
+		field(2, "Automatic Display Brightness (ADB)", "%s",
+		      YESNO(panel_bool(lfp_block->adb, i)));
+		field(2, "Default Display LACE enabled", "%s",
+		      YESNO(panel_bool(lfp_block->lace_enabled_status, i)));
+		field(2, "LACE Aggressiveness", "%d",
+		      lfp_block->aggressiveness[i].lace_aggressiveness);
+		field(2, "DPST Aggressiveness", "%d",
+		      lfp_block->aggressiveness[i].dpst_aggressiveness);
 
 		if (context->bdb->version < 232)
 			continue;
 
-		printf("\t\tEDP 4k/2k HOBL feature: %s\n",
-		       YESNO(panel_bool(lfp_block->hobl, i)));
+		field(2, "EDP 4k/2k HOBL feature", "%s", YESNO(panel_bool(lfp_block->hobl, i)));
 
 		if (context->bdb->version < 233)
 			continue;
 
-		printf("\t\tVariable Refresh Rate (VRR): %s\n",
-		       YESNO(panel_bool(lfp_block->vrr_feature_enabled, i)));
+		field(2, "Variable Refresh Rate (VRR)", "%s",
+		      YESNO(panel_bool(lfp_block->vrr_feature_enabled, i)));
 
 		if (context->bdb->version < 247)
 			continue;
 
-		printf("\t\tELP: %s\n",
-		       YESNO(panel_bool(lfp_block->elp, i)));
-		printf("\t\tOPST: %s\n",
-		       YESNO(panel_bool(lfp_block->opst, i)));
-		printf("\t\tELP Aggressiveness: %d\n",
-		       lfp_block->aggressiveness2[i].elp_aggressiveness);
-		printf("\t\tOPST Aggrgessiveness: %d\n",
-		       lfp_block->aggressiveness2[i].opst_aggressiveness);
+		field(2, "ELP", "%s", YESNO(panel_bool(lfp_block->elp, i)));
+		field(2, "OPST", "%s", YESNO(panel_bool(lfp_block->opst, i)));
+		field(2, "ELP Aggressiveness", "%d", lfp_block->aggressiveness2[i].elp_aggressiveness);
+		field(2, "OPST Aggrgessiveness", "%d",
+		      lfp_block->aggressiveness2[i].opst_aggressiveness);
 	}
 }
 
@@ -2691,7 +2610,7 @@ static void dump_sdvo_lvds_dtd(struct context *context,
 	const struct bdb_sdvo_lvds_dtd *t = block_data(block);
 
 	for (int n = 0; n < ARRAY_SIZE(t->dtd); n++) {
-		printf("\tSDVO Panel %d%s\n", n, sdvo_panel_str(context, n));
+		heading(1, "SDVO Panel %d%s", n, sdvo_panel_str(context, n));
 		print_detail_timing_data(&t->dtd[n]);
 	}
 }
@@ -2702,7 +2621,7 @@ static void dump_sdvo_lvds_pnp_id(struct context *context,
 	const struct bdb_sdvo_lvds_pnp_id *t = block_data(block);
 
 	for (int n = 0; n < ARRAY_SIZE(t->pnp_id); n++) {
-		printf("\tSDVO Panel %d%s\n", n, sdvo_panel_str(context, n));
+		heading(1, "SDVO Panel %d%s", n, sdvo_panel_str(context, n));
 		dump_pnp_id(&t->pnp_id[n]);
 	}
 }
@@ -2713,12 +2632,12 @@ static void dump_sdvo_lvds_pps(struct context *context,
 	const struct bdb_sdvo_lvds_pps *t = block_data(block);
 
 	for (int n = 0; n < ARRAY_SIZE(t->pps); n++) {
-		printf("\tSDVO Panel %d%s\n", n, sdvo_panel_str(context, n));
-		printf("\t\tT0: %d ms\n", t->pps[n].t0);
-		printf("\t\tT1: %d ms\n", t->pps[n].t1);
-		printf("\t\tT2: %d ms\n", t->pps[n].t2);
-		printf("\t\tT3: %d ms\n", t->pps[n].t3);
-		printf("\t\tT4: %d ms\n", t->pps[n].t4);
+		heading(1, "SDVO Panel %d%s", n, sdvo_panel_str(context, n));
+		field(2, "T0", "%d ms", t->pps[n].t0);
+		field(2, "T1", "%d ms", t->pps[n].t1);
+		field(2, "T2", "%d ms", t->pps[n].t2);
+		field(2, "T3", "%d ms", t->pps[n].t3);
+		field(2, "T4", "%d ms", t->pps[n].t4);
 	}
 }
 
@@ -2727,21 +2646,21 @@ static void dump_sdvo_lvds_options(struct context *context,
 {
 	const struct bdb_sdvo_lvds_options *options = block_data(block);
 
-	printf("\tbacklight: %d\n", options->panel_backlight);
-	printf("\th40 type: %d\n", options->h40_set_panel_type);
-	printf("\ttype: %d\n", options->panel_type);
-	printf("\tssc_clk_freq: %d\n", options->ssc_clk_freq);
-	printf("\tals_low_trip: %d\n", options->als_low_trip);
-	printf("\tals_high_trip: %d\n", options->als_high_trip);
+	field(1, "backlight", "%d", options->panel_backlight);
+	field(1, "h40 type", "%d", options->h40_set_panel_type);
+	field(1, "type", "%d", options->panel_type);
+	field(1, "ssc_clk_freq", "%d", options->ssc_clk_freq);
+	field(1, "als_low_trip", "%d", options->als_low_trip);
+	field(1, "als_high_trip", "%d", options->als_high_trip);
 	/*
 	u8 sclalarcoeff_tab_row_num;
 	u8 sclalarcoeff_tab_row_size;
 	u8 coefficient[8];
 	*/
-	printf("\tmisc[0]: %x\n", options->panel_misc_bits_1);
-	printf("\tmisc[1]: %x\n", options->panel_misc_bits_2);
-	printf("\tmisc[2]: %x\n", options->panel_misc_bits_3);
-	printf("\tmisc[3]: %x\n", options->panel_misc_bits_4);
+	field(1, "misc[0]", "%x", options->panel_misc_bits_1);
+	field(1, "misc[1]", "%x", options->panel_misc_bits_2);
+	field(1, "misc[2]", "%x", options->panel_misc_bits_3);
+	field(1, "misc[3]", "%x", options->panel_misc_bits_4);
 }
 
 static void dump_edp_bfi(struct context *context,
@@ -2749,7 +2668,7 @@ static void dump_edp_bfi(struct context *context,
 {
 	const struct bdb_edp_bfi *b = block_data(block);
 
-	printf("\tBFI strucure size: %d\n", b->bfi_structure_size);
+	field(1, "BFI strucure size", "%d", b->bfi_structure_size);
 
 	if (sizeof(b->bfi[0]) != b->bfi_structure_size) {
 		printf("\tBFI struct sizes don't match (expected %zu, got %u), skipping\n",
@@ -2761,14 +2680,13 @@ static void dump_edp_bfi(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
-		printf("\t\tEnable brightness control in CUI: %s\n",
-		       YESNO(b->bfi[i].enable_brightness_control_in_cui));
-		printf("\t\tEnable BFI in driver: %s\n",
-		       YESNO(b->bfi[i].enable_bfi_in_driver));
-		printf("\t\tBrightness percentage when BFI is disabled: %d\n",
-		       b->bfi[i].brightness_percentage_when_bfi_disabled);
+		field(2, "Enable brightness control in CUI", "%s",
+		      YESNO(b->bfi[i].enable_brightness_control_in_cui));
+		field(2, "Enable BFI in driver", "%s", YESNO(b->bfi[i].enable_bfi_in_driver));
+		field(2, "Brightness percentage when BFI is disabled", "%d",
+		      b->bfi[i].brightness_percentage_when_bfi_disabled);
 	}
 }
 
@@ -2804,49 +2722,48 @@ static void dump_chromaticity(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
-		printf("\t\tUse chromaticity values from EDID base block: %s\n",
-		       YESNO(c->chromaticity_from_edid_base_block));
-		printf("\t\tChromaticity enable: %s\n",
-		       YESNO(c->chromaticity_enable));
+		field(2, "Use chromaticity values from EDID base block", "%s",
+		      YESNO(c->chromaticity_from_edid_base_block));
+		field(2, "Chromaticity enable", "%s", YESNO(c->chromaticity_enable));
 
 		x = (c->red_x_hi << 2) | c->red_x_lo;
 		y = (c->red_y_hi << 2) | c->red_y_lo;
-		printf("\t\tRed X coordinate: %f (0x%03x)\n", decode_coordinate(x), x);
-		printf("\t\tRed Y coordinate: %f (0x%03x)\n", decode_coordinate(y), y);
+		field(2, "Red X coordinate", "%f (0x%03x)", decode_coordinate(x), x);
+		field(2, "Red Y coordinate", "%f (0x%03x)", decode_coordinate(y), y);
 
 		x = (c->green_x_hi << 2) | c->green_x_lo;
 		y = (c->green_y_hi << 2) | c->green_y_lo;
-		printf("\t\tGreen X coordinate: %f (0x%03x)\n", decode_coordinate(x), x);
-		printf("\t\tGreen Y coordinate: %f (0x%03x)\n", decode_coordinate(y), y);
+		field(2, "Green X coordinate", "%f (0x%03x)", decode_coordinate(x), x);
+		field(2, "Green Y coordinate", "%f (0x%03x)", decode_coordinate(y), y);
 
 		x = (c->blue_x_hi << 2) | c->blue_x_lo;
 		y = (c->blue_y_hi << 2) | c->blue_y_lo;
-		printf("\t\tBlue X coordinate: %f (0x%03x)\n", decode_coordinate(x), x);
-		printf("\t\tBlue Y coordinate: %f (0x%03x)\n", decode_coordinate(y), y);
+		field(2, "Blue X coordinate", "%f (0x%03x)", decode_coordinate(x), x);
+		field(2, "Blue Y coordinate", "%f (0x%03x)", decode_coordinate(y), y);
 
 		x = (c->white_x_hi << 2) | c->white_x_lo;
 		y = (c->white_y_hi << 2) | c->white_y_lo;
-		printf("\t\tWhite X coordinate: %f (0x%03x)\n", decode_coordinate(x), x);
-		printf("\t\tWhite Y coordinate: %f (0x%03x)\n", decode_coordinate(y), y);
+		field(2, "White X coordinate", "%f (0x%03x)", decode_coordinate(x), x);
+		field(2, "White Y coordinate", "%f (0x%03x)", decode_coordinate(y), y);
 
 		if (context->bdb->version < 211)
 			continue;
 
-		printf("\t\tGamma enable: %s\n", YESNO(l->gamma_enable));
-		printf("\t\tLuminance enable: %s\n", YESNO(l->luminance_enable));
+		field(2, "Gamma enable", "%s", YESNO(l->gamma_enable));
+		field(2, "Luminance enable", "%s", YESNO(l->luminance_enable));
 
-		printf("\t\tMinimum luminance: %f (0x%04x)\n",
-		       decode_luminance(l->min_luminance), l->min_luminance);
-		printf("\t\tMaximum luminance: %f (0x%04x)\n",
-		       decode_luminance(l->max_luminance), l->max_luminance);
-		printf("\t\t1%% maximum luminanace: %f (0x%04x)\n",
-		       decode_luminance(l->one_percent_max_luminance), l->one_percent_max_luminance);
+		field(2, "Minimum luminance", "%f (0x%04x)",
+		      decode_luminance(l->min_luminance), l->min_luminance);
+		field(2, "Maximum luminance", "%f (0x%04x)",
+		      decode_luminance(l->max_luminance), l->max_luminance);
+		field(2, "1% maximum luminanace", "%f (0x%04x)",
+		      decode_luminance(l->one_percent_max_luminance), l->one_percent_max_luminance);
 		if (l->gamma != 0xff)
-			printf("\t\tGamma: %f (0x%02x)\n", decode_gamma(l->gamma), l->gamma);
+			field(2, "Gamma", "%f (0x%02x)", decode_gamma(l->gamma), l->gamma);
 		else
-			printf("\t\tGamma: n/a (0x%02x)\n", l->gamma);
+			field(2, "Gamma", "n/a (0x%02x)", l->gamma);
 	}
 }
 
@@ -2855,9 +2772,9 @@ static void dump_fixed_set_mode(struct context *context,
 {
 	const struct bdb_fixed_set_mode *f = block_data(block);
 
-	printf("\tEnable: %s (0x%02x)\n", YESNO(f->enable), f->enable);
-	printf("\tX Res: %d\n", f->x_res);
-	printf("\tY Res: %d\n", f->y_res);
+	field(1, "Enable", "%s (0x%02x)", YESNO(f->enable), f->enable);
+	field(1, "X Res", "%d", f->x_res);
+	field(1, "Y Res", "%d", f->y_res);
 }
 
 static const char *videomode_color_format(int format)
@@ -2905,92 +2822,94 @@ static void dump_mipi_config(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
-
-		printf("\t\tGeneral Param\n");
-		printf("\t\t\tBTA disable: %s\n", config->bta_disable ? "Disabled" : "Enabled");
-		printf("\t\t\tPanel Rotation: %d degrees\n", config->rotation * 90);
-
-		printf("\t\t\tVideo Mode Color Format: %s\n",
-		       videomode_color_format(config->videomode_color_format));
-		printf("\t\t\tPPS GPIO Pins: %s \n",
-		       config->pwm_blc ? "Using SOC" : "Using PMIC");
-		printf("\t\t\tCABC Support: %s\n",
-		       config->cabc_supported ? "supported" : "not supported");
-		printf("\t\t\tMode: %s\n",
-		       config->is_cmd_mode ? "COMMAND" : "VIDEO");
-		printf("\t\t\tVideo transfer mode: %s (0x%x)\n",
-		       config->video_transfer_mode == 1 ? "non-burst with sync pulse" :
-		       config->video_transfer_mode == 2 ? "non-burst with sync events" :
-		       config->video_transfer_mode == 3 ? "burst" : "<unknown>",
-		       config->video_transfer_mode);
-		printf("\t\t\tDithering: %s\n",
-		       config->enable_dithering ? "done in Display Controller" : "done in Panel Controller");
-
-		printf("\t\tPort Desc\n");
-		printf("\t\t\tPixel overlap: %d\n", config->pixel_overlap);
-		printf("\t\t\tLane Count: %d\n", config->lane_cnt + 1);
-		printf("\t\t\tDual Link Support: %s\n", dual_link_mode(config->dual_link));
-
-		printf("\t\tDphy Flags\n");
-		printf("\t\t\tClock Stop: %s\n",
-		       config->enable_clk_stop ? "ENABLED" : "DISABLED");
-		printf("\t\t\tEOT disabled: %s\n\n",
-		       config->eot_pkt_disabled ? "EOT not to be sent" : "EOT to be sent");
-
-		printf("\t\tHSTxTimeOut: 0x%x\n", config->hs_tx_timeout);
-		printf("\t\tLPRXTimeOut: 0x%x\n", config->lp_rx_timeout);
-		printf("\t\tTurnAroundTimeOut: 0x%x\n", config->turn_around_timeout);
-		printf("\t\tDeviceResetTimer: 0x%x\n", config->device_reset_timer);
-		printf("\t\tMasterinitTimer: 0x%x\n", config->master_init_timer);
-		printf("\t\tDBIBandwidthTimer: 0x%x\n", config->dbi_bw_timer);
-		printf("\t\tLpByteClkValue: 0x%x\n\n", config->lp_byte_clk_val);
-
-		printf("\t\tDphy Params\n");
-		printf("\t\t\tExit to zero Count: 0x%x\n", config->exit_zero_cnt);
-		printf("\t\t\tTrail Count: 0x%X\n", config->trail_cnt);
-		printf("\t\t\tClk zero count: 0x%x\n", config->clk_zero_cnt);
-		printf("\t\t\tPrepare count:0x%x\n\n", config->prepare_cnt);
-
-		printf("\t\tClockLaneSwitchingCount: 0x%x\n", config->clk_lane_switch_cnt);
-		printf("\t\tHighToLowSwitchingCount: 0x%x\n\n", config->hl_switch_cnt);
-
-		printf("\t\tTimings based on Dphy spec\n");
-		printf("\t\t\tTClkMiss: 0x%x\n", config->tclk_miss);
-		printf("\t\t\tTClkPost: 0x%x\n", config->tclk_post);
-		printf("\t\t\tTClkPre: 0x%x\n", config->tclk_pre);
-		printf("\t\t\tTClkPrepare: 0x%x\n", config->tclk_prepare);
-		printf("\t\t\tTClkSettle: 0x%x\n", config->tclk_settle);
-		printf("\t\t\tTClkTermEnable: 0x%x\n\n", config->tclk_term_enable);
-
-		printf("\t\tTClkTrail: 0x%x\n", config->tclk_trail);
-		printf("\t\tTClkPrepareTClkZero: 0x%x\n", config->tclk_prepare_clkzero);
-		printf("\t\tTHSExit: 0x%x\n", config->ths_exit);
-		printf("\t\tTHsPrepare: 0x%x\n", config->ths_prepare);
-		printf("\t\tTHsPrepareTHsZero: 0x%x\n", config->ths_prepare_hszero);
-		printf("\t\tTHSSettle: 0x%x\n", config->ths_settle);
-		printf("\t\tTHSSkip: 0x%x\n", config->ths_skip);
-		printf("\t\tTHsTrail: 0x%x\n", config->ths_trail);
-		printf("\t\tTInit: 0x%x\n", config->tinit);
-		printf("\t\tTLPX: 0x%x\n", config->tlpx);
-
-		printf("\t\tMIPI PPS\n");
-		printf("\t\t\tPanel power ON delay: %d\n", pps->panel_on_delay);
-		printf("\t\t\tPanel power on to Backlight enable delay: %d\n", pps->bl_enable_delay);
-		printf("\t\t\tBacklight disable to Panel power OFF delay: %d\n", pps->bl_disable_delay);
-		printf("\t\t\tPanel power OFF delay: %d\n", pps->panel_off_delay);
-		printf("\t\t\tPanel power cycle delay: %d\n", pps->panel_power_cycle_delay);
-
-		if (context->bdb->version >= 186)
-			printf("\t\tMIPI PWM delays:\n"
-			       "\t\t\tPWM on to backlight enable: %d\n"
-			       "\t\t\tBacklight disable to PWM off: %d\n",
-			       pwm_delays->pwm_on_to_backlight_enable,
-			       pwm_delays->backlight_disable_to_pwm_off);
+		heading(1, "Panel %d%s", i, panel_str(context, i));
+
+		heading(2, "General Param");
+		field(3, "BTA disable", "%s", config->bta_disable ? "Disabled" : "Enabled");
+		field(3, "Panel Rotation", "%d degrees", config->rotation * 90);
+
+		field(3, "Video Mode Color Format", "%s",
+		      videomode_color_format(config->videomode_color_format));
+		field(3, "PPS GPIO Pins", "%s ", config->pwm_blc ? "Using SOC" : "Using PMIC");
+		field(3, "CABC Support", "%s", config->cabc_supported ? "supported" : "not supported");
+		field(3, "Mode", "%s", config->is_cmd_mode ? "COMMAND" : "VIDEO");
+		field(3, "Video transfer mode", "%s (0x%x)",
+		      config->video_transfer_mode == 1 ? "non-burst with sync pulse" :
+		      config->video_transfer_mode == 2 ? "non-burst with sync events" :
+		      config->video_transfer_mode == 3 ? "burst" : "<unknown>",
+		      config->video_transfer_mode);
+		field(3, "Dithering", "%s",
+		      config->enable_dithering ? "done in Display Controller" :
+					         "done in Panel Controller");
+
+		heading(2, "Port Desc");
+		field(3, "Pixel overlap", "%d", config->pixel_overlap);
+		field(3, "Lane Count", "%d", config->lane_cnt + 1);
+		field(3, "Dual Link Support", "%s", dual_link_mode(config->dual_link));
+
+		heading(2, "Dphy Flags");
+		field(3, "Clock Stop", "%s", config->enable_clk_stop ? "ENABLED" : "DISABLED");
+		field(3, "EOT disabled", "%s",
+		      config->eot_pkt_disabled ? "EOT not to be sent" : "EOT to be sent");
+		printf("\n");
+
+		field(2, "HSTxTimeOut", "0x%x", config->hs_tx_timeout);
+		field(2, "LPRXTimeOut", "0x%x", config->lp_rx_timeout);
+		field(2, "TurnAroundTimeOut", "0x%x", config->turn_around_timeout);
+		field(2, "DeviceResetTimer", "0x%x", config->device_reset_timer);
+		field(2, "MasterinitTimer", "0x%x", config->master_init_timer);
+		field(2, "DBIBandwidthTimer", "0x%x", config->dbi_bw_timer);
+		field(2, "LpByteClkValue", "0x%x", config->lp_byte_clk_val);
+		printf("\n");
+
+		heading(2, "Dphy Params");
+		field(3, "Exit to zero Count", "0x%x", config->exit_zero_cnt);
+		field(3, "Trail Count", "0x%X", config->trail_cnt);
+		field(3, "Clk zero count", "0x%x", config->clk_zero_cnt);
+		field(3, "Prepare count", "0x%x", config->prepare_cnt);
+		printf("\n");
+
+		field(2, "ClockLaneSwitchingCount", "0x%x", config->clk_lane_switch_cnt);
+		field(2, "HighToLowSwitchingCount", "0x%x", config->hl_switch_cnt);
+		printf("\n");
+
+		heading(2, "Timings based on Dphy spec");
+		field(3, "TClkMiss", "0x%x", config->tclk_miss);
+		field(3, "TClkPost", "0x%x", config->tclk_post);
+		field(3, "TClkPre", "0x%x", config->tclk_pre);
+		field(3, "TClkPrepare", "0x%x", config->tclk_prepare);
+		field(3, "TClkSettle", "0x%x", config->tclk_settle);
+		field(3, "TClkTermEnable", "0x%x", config->tclk_term_enable);
+		printf("\n");
+
+		field(2, "TClkTrail", "0x%x", config->tclk_trail);
+		field(2, "TClkPrepareTClkZero", "0x%x", config->tclk_prepare_clkzero);
+		field(2, "THSExit", "0x%x", config->ths_exit);
+		field(2, "THsPrepare", "0x%x", config->ths_prepare);
+		field(2, "THsPrepareTHsZero", "0x%x", config->ths_prepare_hszero);
+		field(2, "THSSettle", "0x%x", config->ths_settle);
+		field(2, "THSSkip", "0x%x", config->ths_skip);
+		field(2, "THsTrail", "0x%x", config->ths_trail);
+		field(2, "TInit", "0x%x", config->tinit);
+		field(2, "TLPX", "0x%x", config->tlpx);
+
+		heading(2, "MIPI PPS");
+		field(3, "Panel power ON delay", "%d", pps->panel_on_delay);
+		field(3, "Panel power on to Backlight enable delay", "%d", pps->bl_enable_delay);
+		field(3, "Backlight disable to Panel power OFF delay", "%d", pps->bl_disable_delay);
+		field(3, "Panel power OFF delay", "%d", pps->panel_off_delay);
+		field(3, "Panel power cycle delay", "%d", pps->panel_power_cycle_delay);
+
+		if (context->bdb->version >= 186) {
+			heading(2, "MIPI PWM delays");
+			field(3, "PWM on to backlight enable", "%d",
+			      pwm_delays->pwm_on_to_backlight_enable);
+			field(3, "Backlight disable to PWM off", "%d",
+			      pwm_delays->backlight_disable_to_pwm_off);
+		}
 
 		if (context->bdb->version >= 190)
-			printf("\t\tMIPI PMIC I2C Bus Number: %d\n",
-			       start->pmic_i2c_bus_number[i]);
+			field(2, "MIPI PMIC I2C Bus Number", "%d", start->pmic_i2c_bus_number[i]);
 	}
 }
 
@@ -3004,7 +2923,8 @@ static const uint8_t *mipi_dump_send_packet(const uint8_t *data, uint8_t seq_ver
 	len = *((const uint16_t *) data);
 	data += 2;
 
-	printf("\t\t\tSend DCS: Port %s, VC %d, %s, Type %02x, Length %u, Data",
+	print_indent(3);
+	printf("Send DCS: Port %s, VC %d, %s, Type %02x, Length %u, Data",
 	       (flags >> 3) & 1 ? "C" : "A",
 	       (flags >> 1) & 3,
 	       flags & 1 ? "HS" : "LP",
@@ -3019,7 +2939,7 @@ static const uint8_t *mipi_dump_send_packet(const uint8_t *data, uint8_t seq_ver
 
 static const uint8_t *mipi_dump_delay(const uint8_t *data, uint8_t seq_version)
 {
-	printf("\t\t\tDelay: %u us\n", *((const uint32_t *)data));
+	field(3, "Delay", "%u us", *((const uint32_t *)data));
 
 	return data + 4;
 }
@@ -3063,7 +2983,8 @@ static const uint8_t *mipi_dump_i2c(const uint8_t *data, uint8_t seq_version)
 	offset = *data++;
 	len = *data++;
 
-	printf("\t\t\tSend I2C: Flags %02x, Index %02x, Bus %02x, Address %04x, Offset %02x, Length %u, Data",
+	print_indent(3);
+	printf("Send I2C: Flags %02x, Index %02x, Bus %02x, Address %04x, Offset %02x, Length %u, Data",
 	       flags, index, bus, address, offset, len);
 	for (i = 0; i < len; i++)
 		printf(" %02x", *data++);
@@ -3107,7 +3028,7 @@ static const uint8_t *dump_sequence(const uint8_t *data, uint8_t seq_version)
 {
 	fn_mipi_elem_dump mipi_elem_dump;
 
-	printf("\t\tSequence %u - %s\n", *data, sequence_name(*data));
+	heading(2, "Sequence %u - %s", *data, sequence_name(*data));
 
 	/* Skip Sequence Byte. */
 	data++;
@@ -3320,7 +3241,7 @@ static void dump_mipi_sequence(struct context *context,
 		return;
 	}
 
-	printf("\tSequence block version v%u\n", sequence->version);
+	field(1, "Sequence block version", "v%u", sequence->version);
 
 	/* Fail gracefully for forward incompatible sequence block. */
 	if (sequence->version >= 4) {
@@ -3343,7 +3264,7 @@ static void dump_mipi_sequence(struct context *context,
 		if (!data)
 			return;
 
-		printf("\tPanel %d%s\n", i, panel_str(context, i));
+		heading(1, "Panel %d%s", i, panel_str(context, i));
 
 		/* Parse the sequences. Corresponds to VBT parsing in the kernel. */
 		for (;;) {
@@ -3377,13 +3298,13 @@ static void dump_rgb_palette(struct context *context,
 {
 	const struct bdb_rgb_palette *pal = block_data(block);
 
-	printf("\tIs enabled: %s (0x%02x)\n", YESNO(pal->is_enabled), pal->is_enabled);
+	field(1, "Is enabled", "%s (0x%02x)", YESNO(pal->is_enabled), pal->is_enabled);
 
-	printf("\tRed:\n");
+	heading(1, "Red");
 	hex_dump(pal->red, sizeof(pal->red));
-	printf("\tGreen:\n");
+	heading(1, "Green");
 	hex_dump(pal->green, sizeof(pal->green));
-	printf("\tBlue:\n");
+	heading(1, "Blue");
 	hex_dump(pal->blue, sizeof(pal->blue));
 }
 
@@ -3444,27 +3365,22 @@ static void dump_compression_parameters(struct context *context,
 		if (!dump_panel(context, i))
 			continue;
 
-		printf("\tDSC block %d%s\n", i, panel_str(context, i));
-		printf("\t\tDSC version: %u.%u\n", data->version_major,
-		       data->version_minor);
-		printf("\t\tActual buffer size: %d\n",
-		       actual_buffer_size(data->rc_buffer_block_size,
-					  data->rc_buffer_size));
-		printf("\t\t\tRC buffer block size: %d (%u)\n",
-		       dsc_buffer_block_size(data->rc_buffer_block_size),
-		       data->rc_buffer_block_size);
-		printf("\t\t\tRC buffer size: %u\n", data->rc_buffer_size);
-		printf("\t\tSlices per line: 0x%02x\n", data->slices_per_line);
-		printf("\t\tLine buffer depth: %u bits (%u)\n",
-		       data->line_buffer_depth + 8, data->line_buffer_depth);
-		printf("\t\tBlock prediction enable: %u\n",
-		       data->block_prediction_enable);
-		printf("\t\tMax bpp: %s bpp (%u)\n", dsc_max_bpp(data->max_bpp),
-		       data->max_bpp);
-		printf("\t\tSupport 8 bpc: %u\n", data->support_8bpc);
-		printf("\t\tSupport 10 bpc: %u\n", data->support_10bpc);
-		printf("\t\tSupport 12 bpc: %u\n", data->support_12bpc);
-		printf("\t\tSlice height: %u\n", data->slice_height);
+		heading(1, "DSC block %d%s", i, panel_str(context, i));
+		field(2, "DSC version", "%u.%u", data->version_major, data->version_minor);
+		field(2, "Actual buffer size", "%d",
+		      actual_buffer_size(data->rc_buffer_block_size, data->rc_buffer_size));
+		field(3, "RC buffer block size", "%d (%u)",
+		      dsc_buffer_block_size(data->rc_buffer_block_size), data->rc_buffer_block_size);
+		field(3, "RC buffer size", "%u", data->rc_buffer_size);
+		field(2, "Slices per line", "0x%02x", data->slices_per_line);
+		field(2, "Line buffer depth", "%u bits (%u)",
+		      data->line_buffer_depth + 8, data->line_buffer_depth);
+		field(2, "Block prediction enable", "%u", data->block_prediction_enable);
+		field(2, "Max bpp", "%s bpp (%u)", dsc_max_bpp(data->max_bpp), data->max_bpp);
+		field(2, "Support 8 bpc", "%u", data->support_8bpc);
+		field(2, "Support 10 bpc", "%u", data->support_10bpc);
+		field(2, "Support 12 bpc", "%u", data->support_12bpc);
+		field(2, "Slice height", "%u", data->slice_height);
 	}
 }
 
@@ -3486,11 +3402,11 @@ static void dump_vswing_preemphasis(struct context *context,
 {
 	const struct bdb_vswing_preemph *vs = block_data(block);
 
-	printf("\tNumber of vswing tables: %d\n", vs->num_tables);
-	printf("\tNumber of columns: %d\n", vs->num_columns);
+	field(1, "Number of vswing tables", "%d", vs->num_tables);
+	field(1, "Number of columns", "%d", vs->num_columns);
 
 	for (int n = 0; n < vs->num_tables; n++) {
-		printf("\tVswing Table #%d:\n", n+1);
+		heading(1, "Vswing Table #%d", n+1);
 
 		for (int i = 0; i < 10; i++) {
 			printf("\t\t%s: ", vswing_preemph[i]);
@@ -3502,24 +3418,21 @@ static void dump_vswing_preemphasis(struct context *context,
 	}
 }
 
-static void dump_generic_dtd_entry(const struct generic_dtd_entry *dtd,
-				   const char *prefix)
+static void dump_generic_dtd_entry(const struct generic_dtd_entry *dtd)
 {
-	printf("%shdisplay: %d\n", prefix, dtd->hactive);
-	printf("%shsync [%d, %d] %s\n", prefix,
-	       dtd->hactive + dtd->hfront_porch,
-	       dtd->hactive + dtd->hfront_porch + dtd->hsync,
-	       dtd->hsync_positive_polarity ? "+sync" : "-sync");
-	printf("%shtotal: %d\n", prefix, dtd->hactive + dtd->hblank);
-
-	printf("%svdisplay: %d\n", prefix, dtd->vactive);
-	printf("%svsync [%d, %d] %s\n", prefix,
-	       dtd->vactive + dtd->vfront_porch,
-	       dtd->vactive + dtd->vfront_porch + dtd->vsync,
-	       dtd->vsync_positive_polarity ? "+sync" : "-sync");
-	printf("%svtotal: %d\n", prefix, dtd->vactive + dtd->vblank);
-
-	printf("%sclock: %d\n", prefix, dtd->pixel_clock * 10);
+	field(2, "hdisplay", "%d", dtd->hactive);
+	field(2, "hsync", "[%d, %d] %s",
+	      dtd->hactive + dtd->hfront_porch, dtd->hactive + dtd->hfront_porch + dtd->hsync,
+	      dtd->hsync_positive_polarity ? "+sync" : "-sync");
+	field(2, "htotal", "%d", dtd->hactive + dtd->hblank);
+
+	field(2, "vdisplay", "%d", dtd->vactive);
+	field(2, "vsync", "[%d, %d] %s",
+	      dtd->vactive + dtd->vfront_porch, dtd->vactive + dtd->vfront_porch + dtd->vsync,
+	      dtd->vsync_positive_polarity ? "+sync" : "-sync");
+	field(2, "vtotal", "%d", dtd->vactive + dtd->vblank);
+
+	field(2, "clock", "%d", dtd->pixel_clock * 10);
 }
 
 static void dump_generic_dtd(struct context *context,
@@ -3536,15 +3449,16 @@ static void dump_generic_dtd(struct context *context,
 
 	num_entries = (block->size - sizeof(*gdtd)) / gdtd->gdtd_size;
 
-	printf("\tEntry size: %d\n", gdtd->gdtd_size);
+	field(1, "Entry size", "%d", gdtd->gdtd_size);
 
 	for (int i = 0; i < num_entries; i++) {
 		if (i < 16 && !dump_panel(context, i))
 			continue;
 
-		printf("\tEntry #%d (%s #%d):%s\n", i+1, i < 16 ? "LFP" : "EFP",
-		       i % 16 + 1, i < 16 ? panel_str(context, i) : "");
-		dump_generic_dtd_entry(&gdtd->dtd[i], "\t\t");
+		heading(1, "Entry #%d (%s #%d)%s",
+		        i + 1, i < 16 ? "LFP" : "EFP", i % 16 + 1,
+		        i < 16 ? panel_str(context, i) : "");
+		dump_generic_dtd_entry(&gdtd->dtd[i]);
 	}
 }
 
@@ -3556,19 +3470,19 @@ static void dump_prd_table_old(struct context *context,
 	const struct prd_entry_old *list = block_data(block);
 
 	for (int i = 0; i < prd->num_entries; i++) {
-		printf("\tEntry #%d:\n", i + 1);
-		printf("\t\tDisplays attached: %s (0x%x)\n",
-		       child_device_handle(context, list[i].displays_attached),
-		       list[i].displays_attached);
-		printf("\t\tDisplays in pipe A: %s (0x%x)\n",
-		       child_device_handle(context, list[i].display_in_pipe_a),
-		       list[i].display_in_pipe_a);
-		printf("\t\tDisplays in pipe B: %s (0x%x)\n",
-		       child_device_handle(context, list[i].display_in_pipe_b),
-		       list[i].display_in_pipe_b);
+		heading(1, "Entry #%d", i + 1);
+		field(2, "Displays attached", "%s (0x%x)",
+		      child_device_handle(context, list[i].displays_attached),
+		      list[i].displays_attached);
+		field(2, "Displays in pipe A", "%s (0x%x)",
+		      child_device_handle(context, list[i].display_in_pipe_a),
+		      list[i].display_in_pipe_a);
+		field(2, "Displays in pipe B", "%s (0x%x)",
+		      child_device_handle(context, list[i].display_in_pipe_b),
+		      list[i].display_in_pipe_b);
 	}
 
-	printf("\tNum entries: %d\n", prd->num_entries);
+	field(1, "Num entries", "%d", prd->num_entries);
 }
 
 static void dump_prd_table_new(struct context *context,
@@ -3577,16 +3491,15 @@ static void dump_prd_table_new(struct context *context,
 	const struct bdb_prd_table_new *prd = block_data(block);
 	const struct prd_entry_new *list = prd->list;
 
-	printf("\tNum entries: %d\n", prd->num_entries);
+	field(1, "Num entries", "%d", prd->num_entries);
 
 	for (int i = 0; i < prd->num_entries; i++) {
-		printf("\tEntry #%d:\n", i + 1);
-		printf("\t\tPrimary display: %s (0x%x)\n",
-		       child_device_handle(context, list[i].primary_display),
-		       list[i].primary_display);
-		printf("\t\tSecondary display: %s (0x%x)\n",
-		       child_device_handle(context, list[i].secondary_display),
-		       list[i].secondary_display);
+		heading(1, "Entry #%d", i + 1);
+		field(2, "Primary display", "%s (0x%x)",
+		      child_device_handle(context, list[i].primary_display), list[i].primary_display);
+		field(2, "Secondary display", "%s (0x%x)",
+		      child_device_handle(context, list[i].secondary_display),
+		      list[i].secondary_display);
 	}
 }
 
@@ -4085,17 +3998,19 @@ static void dump_headers(struct context *context)
 	if (context->hexdump)
 		hex_dump(vbt, vbt->header_size);
 
-	printf("\tVBT signature:\t\t\"%.*s\"\n",
-	       (int)sizeof(vbt->signature), vbt->signature);
-	printf("\tVBT version:\t\t0x%04x (%d.%d)\n", vbt->version,
-	       vbt->version / 100, vbt->version % 100);
-	printf("\tVBT header size:\t0x%04x (%u)\n",
-	       vbt->header_size, vbt->header_size);
-	printf("\tVBT size:\t\t0x%04x (%u)\n", vbt->vbt_size, vbt->vbt_size);
-	printf("\tVBT checksum:\t\t0x%02x\n", vbt->vbt_checksum);
-	printf("\tBDB offset:\t\t0x%08x (%u)\n", vbt->bdb_offset, vbt->bdb_offset);
-	for (i = 0; i < ARRAY_SIZE(vbt->aim_offset); i++)
-		printf("\tAIM #%d offset:\t\t0x%08x (%u)\n", i+1, vbt->aim_offset[i], vbt->aim_offset[i]);
+	field(1, "VBT signature", "\"%.*s\"", (int)sizeof(vbt->signature), vbt->signature);
+	field(1, "VBT version", "0x%04x (%d.%d)",
+	      vbt->version, vbt->version / 100, vbt->version % 100);
+	field(1, "VBT header size", "0x%04x (%u)", vbt->header_size, vbt->header_size);
+	field(1, "VBT size", "0x%04x (%u)", vbt->vbt_size, vbt->vbt_size);
+	field(1, "VBT checksum", "0x%02x", vbt->vbt_checksum);
+	field(1, "BDB offset", "0x%08x (%u)", vbt->bdb_offset, vbt->bdb_offset);
+	for (i = 0; i < ARRAY_SIZE(vbt->aim_offset); i++) {
+		char title[32];
+
+		snprintf(title, sizeof(title), "AIM #%d offset", i + 1);
+		field(1, title, "0x%08x (%u)", vbt->aim_offset[i], vbt->aim_offset[i]);
+	}
 
 	printf("\n");
 
@@ -4103,12 +4018,10 @@ static void dump_headers(struct context *context)
 	if (context->hexdump)
 		hex_dump(bdb, bdb->header_size);
 
-	printf("\tBDB signature:\t\t\"%.*s\"\n",
-	       (int)sizeof(bdb->signature), bdb->signature);
-	printf("\tBDB version:\t\t%d\n", bdb->version);
-	printf("\tBDB header size:\t0x%04x (%u)\n",
-	       bdb->header_size, bdb->header_size);
-	printf("\tBDB size:\t\t0x%04x (%u)\n", bdb->bdb_size, bdb->bdb_size);
+	field(1, "BDB signature", "\"%.*s\"", (int)sizeof(bdb->signature), bdb->signature);
+	field(1, "BDB version", "%d", bdb->version);
+	field(1, "BDB header size", "0x%04x (%u)", bdb->header_size, bdb->header_size);
+	field(1, "BDB size", "0x%04x (%u)", bdb->bdb_size, bdb->bdb_size);
 	printf("\n");
 
 	printf("BDB blocks present:");
-- 
2.47.3

