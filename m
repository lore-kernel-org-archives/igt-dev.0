Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20624606A339
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 01:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sd3SQV2J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77F6910E094;
	Thu, 10 Dec 2026 01:59:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2214710E094
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 01:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796867881; x=1828403881;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=77oG5mALWkQWPrY3NiqATtqGoJtGamplmvxLpVLrmQA=;
 b=Sd3SQV2J/MEkMzUZqgSlfhldNvgM3LOmrtYKzv80XU1cw4ubdqfy7qVl
 JS/QbTKT6pgrE19HEDjxXhdoYkyb98FA5or92BMUFIs9I1EbNPL31HO+H
 9zU5I9y7wToDnmKsQ9F+vsgGggvuhOFTKjp/QjdZJx3QbmhpSfcabL+L4
 Mqx9xw7Ozyz5Hah4jogsB8/TWZWLqnbv1GSEf8xYt+RlTGlDiF8UMtMMc
 ipHKytEsOQRZip69d51Ub91KHt5o7bZzhZjV2sNHrc5KBv1wtrDHHvMUp
 1BQm7CYnfIvdub1Xz0e8uYVoH1VCu3+y6oAY5Wo1rnsGZ60f/Vb4Ytx0R Q==;
X-CSE-ConnectionGUID: E7EzxpjQQjyAo3odC3RLIw==
X-CSE-MsgGUID: uQcH7v7dREaqdzmy0Af8pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5765525"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5765525"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:58:00 -0800
X-CSE-ConnectionGUID: XGsSBJxnQcm2UftrAdw3Vg==
X-CSE-MsgGUID: Wjqg3T4ATuayR2sRZKF/uQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15461623"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.245.186])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:57:59 -0800
Date: Thu, 10 Dec 2026 02:57:55 +0100
From: Pawel Sikora <pawel.sikora@linux.intel.com>
To: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Cc: igt-dev@lists.freedesktop.org, Pawel Sikora <pawel.sikora@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: Re: [PATCH i-g-t] lib/igt_amd: Convert doc comments to gtk-doc format
Message-ID: <20261210015155.icosaiqfpbxp7hin@pawelsik-desk>
References: <20261209102604.1931-1-lmamrikishvili01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209102604.1931-1-lmamrikishvili01@gmail.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luka,

Could you please take a look at https://patchwork.freedesktop.org/series/161895/

It is actually great to fix warnings before above mentioned series is ready, 
but it is for your reference what may (or may not :) be coming soon.

I would rather see it as a series of patches to fix all the warnings at once, could you do that?

Otherwise, please do it in next patch series and this could be as a starting point.

Acked-by: Pawel Sikora <pawel.sikora@intel.com>

Kind Regards,
Pawel

On Wed, Dec 09, 2026 at 10:26:03AM +0000, Luka Mamrikishvili wrote:
> Many doc comments in igt_amd.c use Doxygen syntax (@brief, @param,
> @return) or put a short description on the symbol line, which gtk-doc
> can't parse and building docs reports as "Symbol name not found at
> the start of the comment block". Convert doc comments to the gtk-doc
> layout: symbol line, parameters, description, then Returns.
> 
> While at it, fix a few errors/typos in the existing comments:
> - igt_amd_trigger_hotplug was documented as igt_amd_trigger_hotplut
> - is_dp_dsc_supported() and is_dp_fec_supported() documented a
>   @display parameter they don't have; document @connector_name instead
> - igt_amd_output_has_odm_combine_segments() described the dsc entry
>   instead of odm_combine_segments
> - typos in igt_amd_get_subvp_status() parameter descriptions
> 
> No functional changes. This removes all "Symbol name not found" and
> "Parameter description missing" warnings for igt_amd.c from the
> igt-gpu-tools-doc build.
> 
> Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
> Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
> ---
>  lib/igt_amd.c | 287 ++++++++++++++++++++++++++++++++++++--------------
>  1 file changed, 209 insertions(+), 78 deletions(-)
> 
> diff --git a/lib/igt_amd.c b/lib/igt_amd.c
> index ba1cfabcf..f947aa65f 100644
> --- a/lib/igt_amd.c
> +++ b/lib/igt_amd.c
> @@ -251,12 +251,14 @@ bool igt_amd_is_tiled(uint64_t modifier)
>  }
>  
>  /**
> - * @brief generic helper to check if the amdgpu dm debugfs entry defined
> + * amd_has_debugfs:
> + * @drm_fd: DRM file descriptor
> + * @interface_name: The debugfs interface entry name with prefix "amdgpu_"
> + *
> + * Generic helper to check if the amdgpu dm debugfs entry is defined.
>   *
> - * @param drm_fd DRM file descriptor
> - * @param interface_name The debugfs interface entry name with prefix "amdgpu_"
> - * @return true if <debugfs_root>/interface_name exists and defined
> - * @return false otherwise
> + * Returns: true if <debugfs_root>/interface_name exists and is defined,
> + * false otherwise.
>   */
>  static bool amd_has_debugfs(int drm_fd, const char *interface_name)
>  {
> @@ -283,13 +285,16 @@ static bool amd_has_debugfs(int drm_fd, const char *interface_name)
>  
>  
>  /**
> - * @brief generic helper to check if the debugfs entry of given connector has the
> - *        debugfs interface defined.
> - * @param drm_fd: DRM file descriptor
> - * @param connector_name: The connector's name, on which we're reading the status
> - * @param interface_name: The debugfs interface name to check
> - * @return true if <debugfs_root>/connector_name/interface_name exists and defined
> - * @return false otherwise
> + * igt_amd_output_has_debugfs:
> + * @drm_fd: DRM file descriptor
> + * @connector_name: The connector's name, on which we're reading the status
> + * @interface_name: The debugfs interface name to check
> + *
> + * Generic helper to check if the debugfs entry of given connector has the
> + * debugfs interface defined.
> + *
> + * Returns: true if <debugfs_root>/connector_name/interface_name exists and
> + * is defined, false otherwise.
>   */
>  static bool igt_amd_output_has_debugfs(int drm_fd, char *connector_name, const char *interface_name)
>  {
> @@ -315,9 +320,13 @@ static bool igt_amd_output_has_debugfs(int drm_fd, char *connector_name, const c
>  }
>  
>  /**
> - * igt_amd_output_has_dsc: check if connector has dsc debugfs entry
> + * igt_amd_output_has_dsc:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if connector has the dsc_clock_en debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  static bool igt_amd_output_has_dsc(int drm_fd, char *connector_name)
>  {
> @@ -325,9 +334,13 @@ static bool igt_amd_output_has_dsc(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_output_has_odm_combine_segments: check if connector has dsc debugfs entry
> + * igt_amd_output_has_odm_combine_segments:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if the connector has odm_combine_segments debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  bool igt_amd_output_has_odm_combine_segments(int drm_fd, char *connector_name)
>  {
> @@ -335,9 +348,13 @@ bool igt_amd_output_has_odm_combine_segments(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * is_dp_dsc_supported: Checks if connector is DSC capable
> - * @display: A pointer to an #igt_display_t structure
> + * is_dp_dsc_supported:
>   * @drm_fd: DRM file descriptor
> + * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if the connector is DSC capable.
> + *
> + * Returns: true if the connector is DSC capable, false otherwise.
>   */
>  bool is_dp_dsc_supported(int drm_fd, char *connector_name)
>  {
> @@ -363,9 +380,13 @@ bool is_dp_dsc_supported(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * is_dp_fec_supported: Checks if connector is FEC capable
> - * @display: A pointer to an #igt_display_t structure
> + * is_dp_fec_supported:
>   * @drm_fd: DRM file descriptor
> + * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if the connector is FEC capable.
> + *
> + * Returns: true if the connector is FEC capable, false otherwise.
>   */
>  bool is_dp_fec_supported(int drm_fd, char *connector_name)
>  {
> @@ -391,7 +412,7 @@ bool is_dp_fec_supported(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_require_dsc: Checks if connectors have DSC debugfs
> + * igt_amd_require_dsc:
>   * @display: A pointer to an #igt_display_t structure
>   * @drm_fd: DRM file descriptor
>   *
> @@ -411,10 +432,14 @@ void igt_amd_require_dsc(igt_display_t *display, int drm_fd)
>  }
>  
>  /**
> - * igt_amd_read_dsc_clock_status: Read the DSC Clock Enable debugfs
> + * igt_amd_read_dsc_clock_status:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Clock Enable debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_clock_status(int drm_fd, char *connector_name)
>  {
> @@ -438,12 +463,13 @@ int igt_amd_read_dsc_clock_status(int drm_fd, char *connector_name)
>  
>  
>  /**
> - * igt_amd_write_dsc_clock_en: Write the DSC Clock Enable debugfs
> + * igt_amd_write_dsc_clock_en:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   * @dsc_force: DSC force parameter, 0 - DSC automatic, 1 - DSC force on,
>   * 2 - DSC force off
>   *
> + * Writes the DSC Clock Enable debugfs.
>   */
>  void igt_amd_write_dsc_clock_en(int drm_fd, char *connector_name, int dsc_force)
>  {
> @@ -472,12 +498,13 @@ void igt_amd_write_dsc_clock_en(int drm_fd, char *connector_name, int dsc_force)
>  }
>  
>  /**
> - * igt_amd_write_dsc_param_slice_height: Write the DSC Slice Height debugfs
> + * igt_amd_write_dsc_param_slice_height:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   * @slice_height: DSC slice height parameter, accepts any positive integer,
>   * 		  if parameter is negative - it will not write to debugfs.
>   *
> + * Writes the DSC Slice Height debugfs.
>   */
>  void igt_amd_write_dsc_param_slice_height(int drm_fd, char *connector_name, int slice_height)
>  {
> @@ -507,10 +534,14 @@ exit:
>  }
>  
>  /**
> - * igt_amd_read_dsc_param_slice_height: Read the DSC Slice Height debugfs
> + * igt_amd_read_dsc_param_slice_height:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Slice Height debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_param_slice_height(int drm_fd, char *connector_name)
>  {
> @@ -533,12 +564,13 @@ int igt_amd_read_dsc_param_slice_height(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_write_dsc_param_slice_width: Write the DSC Slice Width debugfs
> + * igt_amd_write_dsc_param_slice_width:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   * @slice_width: DSC slice width parameter, accepts any positive integer,
>   * 		 if parameter is negative - it will not write to debugfs.
>   *
> + * Writes the DSC Slice Width debugfs.
>   */
>  void igt_amd_write_dsc_param_slice_width(int drm_fd, char *connector_name, int slice_width)
>  {
> @@ -568,10 +600,14 @@ exit:
>  }
>  
>  /**
> - * igt_amd_read_dsc_param_slice_width: Read the DSC Slice Width debugfs
> + * igt_amd_read_dsc_param_slice_width:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Slice Width debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_param_slice_width(int drm_fd, char *connector_name)
>  {
> @@ -594,12 +630,13 @@ int igt_amd_read_dsc_param_slice_width(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_write_dsc_param_bpp: Write the DSC Bits Per Pixel debugfs
> + * igt_amd_write_dsc_param_bpp:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   * @bpp: DSC bits per pixel parameter, accepts any positive integer,
>   * 	 if parameter is negative - it will not write to debugfs.
>   *
> + * Writes the DSC Bits Per Pixel debugfs.
>   */
>  void igt_amd_write_dsc_param_bpp(int drm_fd, char *connector_name, int bpp)
>  {
> @@ -629,10 +666,14 @@ exit:
>  }
>  
>  /**
> - * igt_amd_read_dsc_param_bpp: Read the DSC Bits Per Pixel debugfs
> + * igt_amd_read_dsc_param_bpp:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Bits Per Pixel debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_param_bpp(int drm_fd, char *connector_name)
>  {
> @@ -655,10 +696,14 @@ int igt_amd_read_dsc_param_bpp(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_read_dsc_param_pic_width: Read the DSC Picture Width debugfs
> + * igt_amd_read_dsc_param_pic_width:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Picture Width debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_param_pic_width(int drm_fd, char *connector_name)
>  {
> @@ -681,10 +726,14 @@ int igt_amd_read_dsc_param_pic_width(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_read_dsc_param_pic_height: Read the DSC Picture Height debugfs
> + * igt_amd_read_dsc_param_pic_height:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Picture Height debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_param_pic_height(int drm_fd, char *connector_name)
>  {
> @@ -707,10 +756,14 @@ int igt_amd_read_dsc_param_pic_height(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_read_dsc_param_chunk_size: Read the DSC Chunk Size debugfs
> + * igt_amd_read_dsc_param_chunk_size:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Chunk Size debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_param_chunk_size(int drm_fd, char *connector_name)
>  {
> @@ -733,10 +786,14 @@ int igt_amd_read_dsc_param_chunk_size(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_read_dsc_param_slice_bpg: Read the DSC Slice BPG Offset debugfs
> + * igt_amd_read_dsc_param_slice_bpg:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we use to read status on
>   *
> + * Reads the DSC Slice BPG Offset debugfs.
> + *
> + * Returns: the value read from debugfs, or 0 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_dsc_param_slice_bpg(int drm_fd, char *connector_name)
>  {
> @@ -759,9 +816,13 @@ int igt_amd_read_dsc_param_slice_bpg(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_output_has_hpd: check if connector has HPD debugfs entry
> + * igt_amd_output_has_hpd:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if the connector has HPD debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  static bool igt_amd_output_has_hpd(int drm_fd, char *connector_name)
>  {
> @@ -769,7 +830,7 @@ static bool igt_amd_output_has_hpd(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_require_hpd: Checks if connectors have HPD debugfs
> + * igt_amd_require_hpd:
>   * @display: A pointer to an #igt_display_t structure
>   * @drm_fd: DRM file descriptor
>   *
> @@ -789,10 +850,11 @@ void igt_amd_require_hpd(igt_display_t *display, int drm_fd)
>  }
>  
>  /**
> - * igt_amd_trigger_hotplut: Triggers a debugfs HPD
> + * igt_amd_trigger_hotplug:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, which we trigger the hotplug on
>   *
> + * Triggers a debugfs HPD.
>   * igt_amd_require_hpd should be called before calling this.
>   */
>  int igt_amd_trigger_hotplug(int drm_fd, char *connector_name)
> @@ -918,9 +980,13 @@ void igt_amd_write_link_settings(
>  }
>  
>  /**
> - * igt_amd_output_has_link_settings: check if connector has link_settings debugfs entry
> + * igt_amd_output_has_link_settings:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if the connector has link_settings debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  bool igt_amd_output_has_link_settings(int drm_fd, char *connector_name)
>  {
> @@ -1012,9 +1078,13 @@ void igt_amd_write_ilr_setting(
>  }
>  
>  /**
> - * igt_amd_output_has_ilr_setting: check if connector has ilr_setting debugfs entry
> + * igt_amd_output_has_ilr_setting:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if connector has ilr_setting debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  bool igt_amd_output_has_ilr_setting(int drm_fd, char *connector_name)
>  {
> @@ -1022,9 +1092,13 @@ bool igt_amd_output_has_ilr_setting(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_output_has_replay_cap: check if eDP connector has replay_capability debugfs entry
> + * igt_amd_output_has_replay_cap:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if eDP connector has replay_capability debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  bool igt_amd_output_has_replay_cap(int drm_fd, char *connector_name)
>  {
> @@ -1032,9 +1106,13 @@ bool igt_amd_output_has_replay_cap(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_replay_support_sink: check if sink device support Panel Replay
> + * igt_amd_replay_support_sink:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if sink device supports Panel Replay.
> + *
> + * Returns: true if the sink device supports Panel Replay, false otherwise.
>   */
>  bool igt_amd_replay_support_sink(int drm_fd, char *connector_name)
>  {
> @@ -1061,9 +1139,14 @@ bool igt_amd_replay_support_sink(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_replay_support_drv: check if driver support Panel Replay
> + * igt_amd_replay_support_drv:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if driver supports Panel Replay.
> + *
> + * Returns: true if the connector has the driver and config support,
> + * false otherwise.
>   */
>  bool igt_amd_replay_support_drv(int drm_fd, char *connector_name)
>  {
> @@ -1090,9 +1173,13 @@ bool igt_amd_replay_support_drv(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_output_has_replay_state: check if eDP connector has replay_state debugfs entry
> + * igt_amd_output_has_replay_state:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if eDP connector has replay_state debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  bool igt_amd_output_has_replay_state(int drm_fd, char *connector_name)
>  {
> @@ -1157,10 +1244,14 @@ static enum replay_state convert_replay_state(uint32_t raw_state)
>  }
>  
>  /**
> - * @brief Read Panel Replay State from debugfs interface
> - * @param drm_fd DRM file descriptor
> - * @param connector_name The connector's name, on which we're reading the status
> - * @return Panel Replay state
> + * igt_amd_read_replay_state:
> + * @drm_fd: DRM file descriptor
> + * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Reads Panel Replay State from debugfs interface.
> + *
> + * Returns: Panel Replay state, or -1 if the connector's debugfs directory
> + * couldn't be opened.
>   */
>  enum replay_state igt_amd_read_replay_state(int drm_fd, char *connector_name)
>  {
> @@ -1185,9 +1276,13 @@ enum replay_state igt_amd_read_replay_state(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_output_has_psr_cap: check if eDP connector has psr_capability debugfs entry
> + * igt_amd_output_has_psr_cap:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if eDP connector has psr_capability debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  bool igt_amd_output_has_psr_cap(int drm_fd, char *connector_name)
>  {
> @@ -1195,10 +1290,14 @@ bool igt_amd_output_has_psr_cap(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_psr_support_sink: check if sink device support PSR
> + * igt_amd_psr_support_sink:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
>   * @mode: expected PSR mode, either PSR1 or PSR2
> + *
> + * Checks if sink device supports PSR.
> + *
> + * Returns: true if the sink device supports PSR in @mode, false otherwise.
>   */
>  bool igt_amd_psr_support_sink(int drm_fd, char *connector_name, enum psr_mode mode)
>  {
> @@ -1230,10 +1329,14 @@ bool igt_amd_psr_support_sink(int drm_fd, char *connector_name, enum psr_mode mo
>  }
>  
>  /**
> - * igt_amd_psr_support_drv: check if AMDGPU kernel driver support PSR
> + * igt_amd_psr_support_drv:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
>   * @mode: expected PSR mode, either PSR1 or PSR2
> + *
> + * Checks if AMDGPU kernel driver supports PSR.
> + *
> + * Returns: true if the connector has driver support in @mode, false otherwise.
>   */
>  bool igt_amd_psr_support_drv(int drm_fd, char *connector_name, enum psr_mode mode)
>  {
> @@ -1262,9 +1365,13 @@ bool igt_amd_psr_support_drv(int drm_fd, char *connector_name, enum psr_mode mod
>  }
>  
>  /**
> - * igt_amd_output_has_psr_state: check if eDP connector has psr_state debugfs entry
> + * igt_amd_output_has_psr_state:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Checks if eDP connector has psr_state debugfs entry.
> + *
> + * Returns: true if the entry exists, false otherwise.
>   */
>  bool igt_amd_output_has_psr_state(int drm_fd, char *connector_name)
>  {
> @@ -1272,10 +1379,14 @@ bool igt_amd_output_has_psr_state(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * @brief Read PSR State from debugfs interface
> - * @param drm_fd DRM file descriptor
> - * @param connector_name The connector's name, on which we're reading the status
> - * @return PSR state as integer
> + * igt_amd_read_psr_state:
> + * @drm_fd: DRM file descriptor
> + * @connector_name: The connector's name, on which we're reading the status
> + *
> + * Reads PSR State from debugfs interface.
> + *
> + * Returns: the PSR state read from debugfs, or -1 if the connector's debugfs
> + * directory couldn't be opened.
>   */
>  int igt_amd_read_psr_state(int drm_fd, char *connector_name)
>  {
> @@ -1298,10 +1409,13 @@ int igt_amd_read_psr_state(int drm_fd, char *connector_name)
>  }
>  
>  /**
> - * igt_amd_allow_edp_hotplug_detect: notify kernel read edp edid all the time
> + * igt_amd_allow_edp_hotplug_detect:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name
>   * @enable: allow or disable kernel read eDP EDID for each display detection
> + *
> + * Notifies kernel read edp edid all the time.
> + *
>   * example usage: echo 0x1 >
>   * /sys/kernel/debug/dri/0/eDP-1/allow_edp_hotplug_detection
>   */
> @@ -1329,10 +1443,13 @@ void igt_amd_allow_edp_hotplug_detect(int drm_fd, char *connector_name, bool ena
>  }
>  
>  /**
> - * igt_amd_disallow_edp_enter_psr: notify kernel skip edp psr setup and enable
> + * igt_amd_disallow_edp_enter_psr:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name
>   * @enable: skip kernel eDP psr setup and enable -- disallow edp enter psr
> + *
> + * Notifies kernel skip edp psr setup and enable.
> + *
>   * example usage: disallow psr
>   * echo 0x1 >
>   * /sys/kernel/debug/dri/0/eDP-1/disallow_edp_enter_psr
> @@ -1373,10 +1490,13 @@ void igt_amd_disallow_edp_enter_psr(int drm_fd, char *connector_name, bool enabl
>  }
>  
>  /**
> - * igt_amd_disallow_edp_enter_replay: notify kernel skip edp replay setup and enable
> + * igt_amd_disallow_edp_enter_replay:
>   * @drm_fd: DRM file descriptor
>   * @connector_name: The connector's name
>   * @enable: skip kernel eDP replay setup and enable -- disallow edp enter replay
> + *
> + * Notifies kernel skip edp replay setup and enable.
> + *
>   * example usage: disallow replay
>   * echo 0x1 >
>   * /sys/kernel/debug/dri/0/eDP-1/disallow_edp_enter_replay
> @@ -1420,14 +1540,16 @@ void igt_amd_disallow_edp_enter_replay(int drm_fd, char *connector_name, bool en
>  }
>  
>  /**
> - * igt_amd_disallow_replay_on_all_edp: toggle Panel Replay entry on every
> - * connected Replay-capable eDP connector on @display.
> + * igt_amd_disallow_replay_on_all_edp:
>   * @drm_fd: DRM file descriptor
>   * @display: target display (already initialised via igt_display_require)
>   * @disallow: true to disable Panel Replay entry (e.g. during a test that
>   *            cannot tolerate self-refresh), false to restore.
>   *
> - * Returns true if at least one eDP was reconfigured, so callers can cache
> + * Toggles Panel Replay entry on every connected Replay-capable eDP
> + * connector on @display.
> + *
> + * Returns: true if at least one eDP was reconfigured, so callers can cache
>   * the value and decide whether a restore call is needed later.
>   */
>  bool igt_amd_disallow_replay_on_all_edp(int drm_fd, igt_display_t *display, bool disallow)
> @@ -1491,11 +1613,12 @@ static bool get_dm_capabilities(int drm_fd, char *buf, size_t size)
>  }
>  
>  /**
> - * @brief check if AMDGPU mall_capable interface entry exist and defined
> + * igt_amd_get_mall_status:
> + * @drm_fd: DRM file descriptor
> + * @supported: will be set to true if hardware supports MALL
> + * @enabled: will be set to true if MALL is currently in use
>   *
> - * @param drm_fd DRM file descriptor
> - * @param supported will be set to true if hardware supports MALL
> - * @param enabled will be set to true if MALL is currently in use
> + * Checks if AMDGPU mall_capable interface entry exist and is defined.
>   */
>  void igt_amd_get_mall_status(int drm_fd, bool *supported, bool *enabled)
>  {
> @@ -1518,11 +1641,12 @@ void igt_amd_get_mall_status(int drm_fd, bool *supported, bool *enabled)
>  }
>  
>  /**
> - * @brief check if AMDGPU sub-viewport support exists
> + * igt_amd_get_subvp_status:
> + * @drm_fd: DRM file descriptor
> + * @supported: set to true if hardware supports subviewport
> + * @enabled: set to true if subviewport is currently in use
>   *
> - * @param drm_fd DRM file descriptor
> - * @param supported set to true if harwdare supports subviewport
> - * @param enabled set tot true if subviewport is currently in use
> + * Checks if AMDGPU sub-viewport support exists.
>   */
>  void igt_amd_get_subvp_status(int drm_fd, bool *supported, bool *enabled)
>  {
> @@ -1545,11 +1669,14 @@ void igt_amd_get_subvp_status(int drm_fd, bool *supported, bool *enabled)
>  }
>  
>  /**
> - * @brief check if AMDGPU DM visual confirm debugfs interface entry exist and defined
> + * igt_amd_has_visual_confirm:
> + * @drm_fd: DRM file descriptor
> + *
> + * Checks if AMDGPU DM visual confirm debugfs interface entry exists and
> + * is defined.
>   *
> - * @param drm_fd DRM file descriptor
> - * @return true if visual confirm debugfs interface exists and defined
> - * @return false otherwise
> + * Returns: true if visual confirm debugfs interface exists and is defined,
> + * false otherwise.
>   */
>  bool igt_amd_has_visual_confirm(int drm_fd)
>  {
> @@ -1557,10 +1684,13 @@ bool igt_amd_has_visual_confirm(int drm_fd)
>  }
>  
>  /**
> - * @brief Read amdgpu DM visual confirm debugfs interface
> + * igt_amd_get_visual_confirm:
> + * @drm_fd: DRM file descriptor
> + *
> + * Reads amdgpu DM visual confirm debugfs interface.
>   *
> - * @param drm_fd DRM file descriptor
> - * @return int visual confirm debug option as integer
> + * Returns: the visual confirm debug option, or -1 if the debugfs directory
> + * couldn't be opened.
>   */
>  int  igt_amd_get_visual_confirm(int drm_fd)
>  {
> @@ -1583,12 +1713,13 @@ int  igt_amd_get_visual_confirm(int drm_fd)
>  }
>  
>  /**
> - * @brief Write amdgpu DM visual confirm debug option to debugfs interface
> + * igt_amd_set_visual_confirm:
> + * @drm_fd: DRM file descriptor
> + * @option: amdgpu DC visual confirm debug option
> + *
> + * Writes amdgpu DM visual confirm debug option to debugfs interface.
>   *
> - * @param drm_fd DRM file descriptor
> - * @param option amdgpu DC visual confirm debug option
> - * @return true if set visual confirm option success
> - * @return false otherwise
> + * Returns: true if set visual confirm option success, false otherwise.
>   */
>  bool igt_amd_set_visual_confirm(int drm_fd, enum amdgpu_debug_visual_confirm option)
>  {
> -- 
> 2.53.0
> 
