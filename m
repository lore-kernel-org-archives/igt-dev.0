Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72107606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 19:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZXiXlk0R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F9E9112BCB;
	Wed, 16 Dec 2026 19:04:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3948E112BCA
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 19:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447787; x=1828983787;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=zVNYJSjEWMolX+j6ZUfsdfmnO1ljo3KzPIAcNSapNRw=;
 b=ZXiXlk0RyYdiEZDgjLe4YPlxqt8+JzSNu/3SoPRY0BQzfATtAagjZG6V
 3KtjBKggshuoEgxFFPsdZ4OP2Gl/gIxJl5XG23TIRYIxDjXFqC4YTYaQ2
 weK+8Iz4a6bOFUUCCd36K6I2yh71z42tbR8vDqI3Nxi5ylGJUzQmWwSUT
 CKR0BKIhaFGv1/Yn9VvY1zdEkn0B55vSuJ3SSRq0TXH+SXRENVYwoOtSd
 w1tRYioU8ama1DtLZm23uzRZvsl3CDLq0Ftnz81eIw8GaTrhhq4eqv7eq
 ivkuegLjiYMGPzE0jkY1w+fL2qvqdIze4Z4IYKRpvp5okZRCQkEhDOzHu Q==;
X-CSE-ConnectionGUID: 7PHJfmE5TTmzHTcPz620EA==
X-CSE-MsgGUID: NfIemo9hTf+XswjFiMXThQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6413547"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6413547"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:03:06 -0800
X-CSE-ConnectionGUID: 5hj8pgmhSP+4hbQiWIDpIg==
X-CSE-MsgGUID: VNc/ulKAQaeicGiUWN1NBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17392456"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:03:05 -0800
Date: Wed, 16 Dec 2026 20:03:02 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 5/7] tools/intel_vbt_decode: add indented printf
 helpers and use them
Message-ID: <4l2dsbiny2pvt27ax7e45agjx3sini4zsae7s4mcss3jw3i6nq@sc3navhy6rty>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, igt-dev@lists.freedesktop.org
References: <cover.1797337500.git.jani.nikula@intel.com>
 <e6f84970812c0277d6dfe38220dec82694137d88.1797337500.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <e6f84970812c0277d6dfe38220dec82694137d88.1797337500.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jani,
On 2026-12-15 at 14:26:22 +0200, Jani Nikula wrote:
> Most of the printfs in intel_vbt_decode.c have a bunch of leading \t's,
> making the format strings difficult to read. Observe that you mostly
> have printing of headings and fields, and they could all be printed with
> a couple of helpers. Add heading() and field() helpers that take the
> indent level as parameter and use them.
> 
> Some places need a little bit of unification or other changes to make it
> happen:
> 
> - Give panel and SDVO panel headings, display toggle lists, ALS entries,
>   MIPI config sections and sequences, and DSC blocks a trailing colon.
>   In dump_generic_dtd(), put the colon after the panel annotation.
> 
> - In dump_child_device(), use "label: value" instead of a question mark
>   for the TMDS, DP and HDMI compatibility flags. Use the same separator
>   for hsync and vsync in print_detail_timing_data() and
>   dump_generic_dtd_entry(), the prepare count in dump_mipi_config(),
>   and the sequence block version in dump_mipi_sequence().
> 
> - Drop the prefix argument from dump_generic_dtd_entry(); its only
>   caller always requested two tabs.
> 
> - In dump_headers(), replace tab-aligned VBT and BDB values with the
>   usual single space after the colon. Use snprintf() to build each
>   "AIM #N offset" title because field() only formats the value.
> 
> - In dump_chromaticity(), use a literal percent sign in the 1% maximum
>   luminance title now that it is no longer a format string.
> 
> - In dump_edp() and dump_mipi_config(), split the multi-line PWM delay
>   printf into a heading and two fields under the same version check.
> 
> - Print blank lines separately in the display select/remove tables and
>   MIPI config dump; field() already terminates the field line.
> 
> - In mipi_dump_send_packet() and mipi_dump_i2c(), use print_indent()
>   directly so the data bytes can still be appended to the same line.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> 

One empty line here? checkpatch found some issues, you can ignore
most like line too long but imho spaces around '+' could be fixed,
as you already touch that code. I didn't review it only glanced
over so with or without fixes for '+' this LGTM

Acked-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil


> ---
> 
> This should allow for easiest review:
> 
> git show --color-words='\\.|[[:alnum:]_]+|[^[:space:]]'
> ---
>  tools/intel_vbt_decode.c | 1757 ++++++++++++++++++--------------------
>  1 file changed, 835 insertions(+), 922 deletions(-)
> 
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index e853a2bb13ed..9172588dca30 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -110,6 +110,37 @@ static void hex_dump(const void *data, uint32_t size)
>  	printf("\n\n");
>  }
>  
> +static void print_indent(int indent)
> +{
> +	for (int i = 0; i < indent; i++)
> +		putchar('\t');
> +}
> +
> +__attribute__((__format__(printf, 3, 4)))
> +static void field(int indent, const char *title, const char *format, ...)
> +{
> +	va_list ap;
> +
> +	print_indent(indent);
> +	printf("%s: ", title);
> +	va_start(ap, format);
> +	vprintf(format, ap);
> +	va_end(ap);
> +	putchar('\n');
> +}
> +
> +__attribute__((__format__(printf, 2, 3)))
> +static void heading(int indent, const char *format, ...)
> +{
> +	va_list ap;
> +
> +	print_indent(indent);
> +	va_start(ap, format);
> +	vprintf(format, ap);
> +	va_end(ap);
> +	puts(":");
> +}
> +
>  static bool dump_panel(const struct context *context, int panel_type)
>  {
>  	return panel_type == context->panel_type ||
> @@ -665,58 +696,52 @@ static void dump_general_features(struct context *context,
>  {
>  	const struct bdb_general_features *features = block_data(block);
>  
> -	printf("\tPanel fitting: %s (0x%x)\n",
> -	       to_str(panel_fitting_str, features->panel_fitting), features->panel_fitting);
> -	printf("\tFlexaim: %s\n", YESNO(features->flexaim));
> -	printf("\tMessage: %s\n", YESNO(features->msg_enable));
> -	printf("\tClear screen: %d\n", features->clear_screen);
> -	printf("\tDVO color flip required: %s\n", YESNO(features->color_flip));
> -
> -	printf("\tExternal VBT: %s\n", YESNO(features->download_ext_vbt));
> -	printf("\tLVDS SSC Enable: %s\n", YESNO(features->enable_ssc));
> -	printf("\tLVDS SSC frequency: %d MHz (0x%x)\n",
> -	       decode_ssc_freq(context, features->ssc_freq),
> -	       features->ssc_freq);
> -	printf("\tLFP on override: %s\n",
> -	       YESNO(features->enable_lfp_on_override));
> -	printf("\tDisable SSC on clone: %s\n",
> -	       YESNO(features->disable_ssc_ddt));
> -	printf("\tUnderscan support for VGA timings: %s\n",
> -	       YESNO(features->underscan_vga_timings));
> +	field(1, "Panel fitting", "%s (0x%x)",
> +	      to_str(panel_fitting_str, features->panel_fitting), features->panel_fitting);
> +	field(1, "Flexaim", "%s", YESNO(features->flexaim));
> +	field(1, "Message", "%s", YESNO(features->msg_enable));
> +	field(1, "Clear screen", "%d", features->clear_screen);
> +	field(1, "DVO color flip required", "%s", YESNO(features->color_flip));
> +
> +	field(1, "External VBT", "%s", YESNO(features->download_ext_vbt));
> +	field(1, "LVDS SSC Enable", "%s", YESNO(features->enable_ssc));
> +	field(1, "LVDS SSC frequency", "%d MHz (0x%x)",
> +	      decode_ssc_freq(context, features->ssc_freq), features->ssc_freq);
> +	field(1, "LFP on override", "%s", YESNO(features->enable_lfp_on_override));
> +	field(1, "Disable SSC on clone", "%s", YESNO(features->disable_ssc_ddt));
> +	field(1, "Underscan support for VGA timings", "%s", YESNO(features->underscan_vga_timings));
[cut]
>  static void dump_generic_mode_timings(const struct generic_mode_timings *t)
>  {
> -	printf("\t\tDotclock: %d kHz\n", t->dotclock_khz);
> -	printf("\t\tHorizontal active: %d\n", t->hdisplay+1);
> -	printf("\t\tHorizontal total: %d\n", t->htotal+1);
> -	printf("\t\tHorizontal blank start: %d\n", t->hblank_start+1);
> -	printf("\t\tHorizontal blank end: %d\n", t->hblank_end+1);
> -	printf("\t\tHorizontal sync start: %d\n", t->hsync_start+1);
> -	printf("\t\tHorizontal sync end: %d\n", t->hsync_end+1);
> -	printf("\t\tVertical active: %d\n", t->vdisplay+1);
> -	printf("\t\tVertical total: %d\n", t->vtotal+1);
> -	printf("\t\tVertical blank start: %d\n", t->vblank_start+1);
> -	printf("\t\tVertical blank end: %d\n", t->vblank_end+1);
> -	printf("\t\tVertical sync start: %d\n", t->vsync_start+1);
> -	printf("\t\tVertical sync end: %d\n", t->vsync_end+1);
> +	field(2, "Dotclock", "%d kHz", t->dotclock_khz);
> +	field(2, "Horizontal active", "%d", t->hdisplay+1);
> +	field(2, "Horizontal total", "%d", t->htotal+1);
> +	field(2, "Horizontal blank start", "%d", t->hblank_start+1);
> +	field(2, "Horizontal blank end", "%d", t->hblank_end+1);
> +	field(2, "Horizontal sync start", "%d", t->hsync_start+1);
> +	field(2, "Horizontal sync end", "%d", t->hsync_end+1);
> +	field(2, "Vertical active", "%d", t->vdisplay+1);
> +	field(2, "Vertical total", "%d", t->vtotal+1);
> +	field(2, "Vertical blank start", "%d", t->vblank_start+1);
> +	field(2, "Vertical blank end", "%d", t->vblank_end+1);
> +	field(2, "Vertical sync start", "%d", t->vsync_start+1);
> +	field(2, "Vertical sync end", "%d", t->vsync_end+1);
>  }
[cut]
