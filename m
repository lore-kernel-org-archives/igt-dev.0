Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55C0606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CZ64EXu/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C5261121F8;
	Tue, 15 Dec 2026 19:05:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 960551121DC
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797361484; x=1828897484;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=l2y6huoCdK8iM2FP1UWLkRlkYoR5PEE/+bWpAU0qmLY=;
 b=CZ64EXu/tXT3g0x0jCwYyhG7Y77NfuCT6J5kbkNineEy70YYN7WYRv07
 sI3Z5HE27YC+aVzJ8+etoSNxFNpuvYuY/DQX/UFoSmOMduOFSGfczEbsE
 Wf6SiF5yWBlJZWbZObEYhulWNB6P0E0oICJlCyEPvv9A9WBtysd2xxPFN
 wyLnpMBqZ2bq5k9DjkOPjs7lKO5GyIYeSvo1ZiP7pFwe3BEgM7RmZIUjZ
 WJKQw/LuTaGlCCKCa52JtjMzDiOrh5t60BtVtqEVkJgCMr0IG11uiRgrl
 Gfn5OjXxEd5ok/H7Y36SoaRsuU0L2455FHS5eMY+N5/8tH6DinRMQaB1/ A==;
X-CSE-ConnectionGUID: JltyX01gTf2AIO6Zw4oVgA==
X-CSE-MsgGUID: ONTaWuZlRr6yfmPA0WbbMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="675351"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="675351"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:04:43 -0800
X-CSE-ConnectionGUID: OGOxvXrSR6+EKGYHgAWCNQ==
X-CSE-MsgGUID: h8cVwQnTTTCUI5MBQk8fYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17150746"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:04:41 -0800
Date: Tue, 15 Dec 2026 20:04:38 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH v2 07/17] lib/iga64_macros: use stateless A64 addressing
 for xe-xe3 sends
Message-ID: <bmecvilc5nhddxjccf6ymsiarobqrcyunyzbiarqc4i4wuvrad@flvxj2unrhle>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
 <20261215-xe3p_lib_changes-v2-7-7127568e9f02@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-xe3p_lib_changes-v2-7-7127568e9f02@intel.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:45:13PM +0100, Andrzej Hajda wrote:
> Stateful addressing should not be used in SIP, bspec 47629, 57045.
> The patch does not touch platforms older than 12.60. Since
> they are missing support for some 64bit operation they will be
> handled in separate patchset.
> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_fill.c.gen.iga64_codes.c                |   2 +-
>  lib/gpgpu_shader.c.gen.iga64_codes.c              | 297 +++++++---------------
>  lib/iga64_macros.h                                |  31 ++-
>  tests/intel/xe_eudebug_online.c.gen.iga64_codes.c |  29 +--
>  tests/intel/xe_exec_sip.c.gen.iga64_codes.c       |   2 +-
>  tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c |   2 +-
>  6 files changed, 113 insertions(+), 250 deletions(-)
> 
> diff --git a/lib/gpgpu_fill.c.gen.iga64_codes.c b/lib/gpgpu_fill.c.gen.iga64_codes.c
> index dce3d4ba289f..bf905f87dd1f 100644
> --- a/lib/gpgpu_fill.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_fill.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS c111f799d2e16a48b151d3b560a3aac3
> +#define MD5_SUM_IGA64_ASMS f83fbf1f5b375a25dd9a2f45161fbc20
>  
>  struct iga64_template const iga64_code_xe3p_gpgpu_fill[] = {
>  	{ .gfx_ver = 3500, .size = 144, .code = (const uint32_t []) {
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index ab545b1a672c..ae67c5a67b7d 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS e8a4a5e7e962d037f8d101329dd25f64
> +#define MD5_SUM_IGA64_ASMS f4b5c47580e19f73c017d317a68a4e5a
>  
>  struct iga64_template const iga64_code_read_a64_d32[] = {
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> @@ -61,60 +61,37 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 3000, .size = 60, .code = (const uint32_t []) {
> -		0x80000966, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> -		0x80000961, 0x1e050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x1f0c0000, 0xf0061e0c, 0x00800000,
> -		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
> -		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
> -		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
> -	{ .gfx_ver = 2000, .size = 48, .code = (const uint32_t []) {
> +	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> -		0x800c0961, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04800000,
> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>  		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
>  		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1270, .size = 52, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
> -		0x80030961, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80004031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
> +		0x80000941, 0x1e058220, 0x02000144, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80005101, 0x00010000, 0x00000000, 0x00000000,
> +		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>  		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
>  		0x81000965, 0x80218220, 0x02008020, 0xc0ded003,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1260, .size = 48, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> -		0x800c0961, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e154220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e254220, 0x00000000, 0x00000003,
> -		0x80000061, 0x1e450220, 0x00000054, 0x00000000,
> -		0x80032031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>  		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
>  		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
> @@ -214,68 +191,47 @@ struct iga64_template const iga64_code_write_on_exception[] = {
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 3000, .size = 64, .code = (const uint32_t []) {
> -		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
> -		0x80000061, 0x04050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0xc0ded000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded001,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x80000965, 0x03058220, 0x02008010, 0xc0ded003,
> -		0x80000961, 0x30014220, 0x00000000, 0x00000000,
> -		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
> -		0x84032031, 0x00000000, 0xf00e040c, 0x0080050c,
> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
>  	{ .gfx_ver = 2000, .size = 52, .code = (const uint32_t []) {
>  		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0xc0ded000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded001,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> +		0x80000069, 0x04058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x04058220, 0x02000404, 0xc0ded000,
> +		0x80000040, 0x04158220, 0x02000064, 0xc0ded001,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>  		0x80000965, 0x03058220, 0x02008010, 0xc0ded003,
>  		0x80000961, 0x30014220, 0x00000000, 0x00000000,
>  		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
> -		0x84032031, 0x00000000, 0xd00e0494, 0x04800000,
> +		0x84032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1270, .size = 60, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1270, .size = 52, .code = (const uint32_t []) {
>  		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
> -		0x80030061, 0x04054220, 0x00000000, 0x00000000,
>  		0x80000069, 0x04058220, 0x02000024, 0x00000002,
>  		0x80001940, 0x04058220, 0x02000404, 0xc0ded000,
>  		0x80000040, 0x04258220, 0x020000c4, 0xc0ded001,
> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>  		0x80000965, 0x03058220, 0x02008020, 0xc0ded003,
>  		0x80000961, 0x30014220, 0x00000000, 0x00000000,
>  		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x81004031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x81009031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1260, .size = 56, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1260, .size = 52, .code = (const uint32_t []) {
>  		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
>  		0x80000069, 0x04058220, 0x02000014, 0x00000002,
>  		0x80001940, 0x04058220, 0x02000404, 0xc0ded000,
>  		0x80000040, 0x04158220, 0x02000064, 0xc0ded001,
> -		0x80000061, 0x04254220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04450220, 0x00000054, 0x00000000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
>  		0x80000965, 0x03058220, 0x02008010, 0xc0ded003,
>  		0x80000961, 0x30014220, 0x00000000, 0x00000000,
>  		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
> -		0x84032031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x84032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> @@ -377,56 +333,38 @@ struct iga64_template const iga64_code_media_block_write[] = {
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 3000, .size = 52, .code = (const uint32_t []) {
> -		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
> -		0x80000061, 0x04050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x00000000, 0xf00e040c, 0x0080050c,
> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>  		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x00000000, 0xd00e0494, 0x04800000,
> +		0x80000069, 0x04058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> +		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1270, .size = 48, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
>  		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
> -		0x80030061, 0x04054220, 0x00000000, 0x00000000,
>  		0x80000069, 0x04058220, 0x02000024, 0x00000002,
>  		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>  		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> +		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1260, .size = 44, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>  		0x80000061, 0x05054220, 0x00000000, 0xc0ded001,
> -		0x800c0061, 0x04054220, 0x00000000, 0x00000000,
>  		0x80000069, 0x04058220, 0x02000014, 0x00000002,
>  		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>  		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04254220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04450220, 0x00000054, 0x00000000,
> -		0x80032031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> @@ -499,56 +437,38 @@ struct iga64_template const iga64_code_media_block_write_aip[] = {
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 3000, .size = 52, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x80000961, 0x04050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x00000000, 0xf00e040c, 0x0080050c,
> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>  		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x800c0961, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x00000000, 0xd00e0494, 0x04800000,
> +		0x80000969, 0x04058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> +		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1270, .size = 48, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
>  		0x80000961, 0x05050220, 0x00008040, 0x00000000,
> -		0x80030961, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04058220, 0x02000024, 0x00000002,
> +		0x80000969, 0x04058220, 0x02000024, 0x00000002,
>  		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>  		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> +		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1260, .size = 44, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>  		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x800c0961, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04058220, 0x02000014, 0x00000002,
> +		0x80000969, 0x04058220, 0x02000014, 0x00000002,
>  		0x80001940, 0x04058220, 0x02000404, 0x00000000,
>  		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04254220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04450220, 0x00000054, 0x00000000,
> -		0x80032031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> +		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> @@ -601,66 +521,41 @@ struct iga64_template const iga64_code_common_target_write[] = {
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 3000, .size = 64, .code = (const uint32_t []) {
> +	{ .gfx_ver = 2000, .size = 44, .code = (const uint32_t []) {
>  		0x80100061, 0x1f054220, 0x00000000, 0x00000000,
>  		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
>  		0x80000061, 0x1f154220, 0x00000000, 0xc0ded002,
>  		0x80000061, 0x1f254220, 0x00000000, 0xc0ded003,
>  		0x80000061, 0x1f354220, 0x00000000, 0xc0ded004,
> -		0x80000061, 0x1e050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e754220, 0x00000000, 0x0000000f,
> -		0x80032031, 0x00000000, 0xf00e1e0c, 0x00801f0c,
> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80032031, 0x00000000, 0xfb081e0c, 0x00a01f0c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 2000, .size = 52, .code = (const uint32_t []) {
> -		0x80100061, 0x1f054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
> -		0x80000061, 0x1f154220, 0x00000000, 0xc0ded002,
> -		0x80000061, 0x1f254220, 0x00000000, 0xc0ded003,
> -		0x80000061, 0x1f354220, 0x00000000, 0xc0ded004,
> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e754220, 0x00000000, 0x0000000f,
> -		0x80032031, 0x00000000, 0xd00e1e94, 0x04800000,
> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
> -	{ .gfx_ver = 1270, .size = 56, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
>  		0x80040061, 0x1f054220, 0x00000000, 0x00000000,
>  		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
>  		0x80000061, 0x1f254220, 0x00000000, 0xc0ded002,
>  		0x80000061, 0x1f454220, 0x00000000, 0xc0ded003,
>  		0x80000061, 0x1f654220, 0x00000000, 0xc0ded004,
> -		0x80030061, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e454220, 0x00000000, 0x0000000f,
> -		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80004031, 0x00000000, 0xc0001e14, 0x02a00000,
> +		0x80000041, 0x1e058220, 0x02000144, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80009031, 0x00000000, 0xfb081e0c, 0x00a01f0c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1260, .size = 52, .code = (const uint32_t []) {
> +	{ .gfx_ver = 1260, .size = 44, .code = (const uint32_t []) {
>  		0x80100061, 0x1f054220, 0x00000000, 0x00000000,
>  		0x80000061, 0x1f054220, 0x00000000, 0xc0ded001,
>  		0x80000061, 0x1f154220, 0x00000000, 0xc0ded002,
>  		0x80000061, 0x1f254220, 0x00000000, 0xc0ded003,
>  		0x80000061, 0x1f354220, 0x00000000, 0xc0ded004,
> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e154220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e254220, 0x00000000, 0x0000000f,
> -		0x80000061, 0x1e450220, 0x00000054, 0x00000000,
> -		0x80032031, 0x00000000, 0xc0001e14, 0x02a00000,
> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80032031, 0x00000000, 0xfb081e0c, 0x00a01f0c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> @@ -762,52 +657,32 @@ struct iga64_template const iga64_code_jump_dw_neq[] = {
>  		0x84000020, 0x00004000, 0x00000000, 0xffffff60,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 3000, .size = 48, .code = (const uint32_t []) {
> -		0x80000061, 0x1e050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x1f0c0000, 0xf0061e0c, 0x00800000,
> -		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
> -		0x84000020, 0x00004000, 0x00000000, 0xffffff60,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
> -	{ .gfx_ver = 2000, .size = 36, .code = (const uint32_t []) {
> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
> -		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04800000,
> +	{ .gfx_ver = 2000, .size = 28, .code = (const uint32_t []) {
> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>  		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
> -		0x84000020, 0x00004000, 0x00000000, 0xffffff90,
> +		0x84000020, 0x00004000, 0x00000000, 0xffffffb0,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
> -		0x80030061, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80004031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
> +	{ .gfx_ver = 1270, .size = 32, .code = (const uint32_t []) {
> +		0x80000041, 0x1e058220, 0x02000144, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80005101, 0x00010000, 0x00000000, 0x00000000,
> +		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>  		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
> -		0x81000020, 0x00004000, 0x00000000, 0xffffff80,
> +		0x81000020, 0x00004000, 0x00000000, 0xffffffa0,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1260, .size = 36, .code = (const uint32_t []) {
> -		0x800c0061, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e154220, 0x00000000, 0xc0ded000,
> -		0x80000061, 0x1e254220, 0x00000000, 0x00000003,
> -		0x80000061, 0x1e450220, 0x00000054, 0x00000000,
> -		0x80032031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
> +	{ .gfx_ver = 1260, .size = 28, .code = (const uint32_t []) {
> +		0x80000041, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
> +		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>  		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
> -		0x84000020, 0x00004000, 0x00000000, 0xffffff90,
> +		0x84000020, 0x00004000, 0x00000000, 0xffffffb0,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 1250, .size = 40, .code = (const uint32_t []) {
> diff --git a/lib/iga64_macros.h b/lib/iga64_macros.h
> index 9ccc8ebbde34..fc30d06b3e39 100644
> --- a/lib/iga64_macros.h
> +++ b/lib/iga64_macros.h
> @@ -49,16 +49,11 @@
>  (W)	mov (1)		dst.2:ud	(width - 1):ud		;\
>  (W)	mov (1)		dst.4:ud	R0_FFTID
>  
> -#if GFX_VER < 3000
> -#define SET_SURFACE_DESC(dst)			\
> -(W)	mov (8)		dst.0:ud	0x0:ud
> -#else
>  #define SET_SURFACE_DESC(dst)					\
>  (W)	mov (1)		dst.0:uq	R1_TGT_ADDRESS		;\
>  (W)	add (1)		dst.2:ud	R1_TGT_WIDTH	-1:d	;\
>  (W)	add (1)		dst.3:ud	R1_TGT_HEIGHT	-1:d	;\
>  (W)	add (1)		dst.4:ud	R1_TGT_WIDTH	-1:d
> -#endif
>  
>  #define SET_SHARED_MEDIA_A2DBLOCK_PAYLOAD(dst, y, width)	\
>  	SET_SURFACE_DESC(dst)					;\
> @@ -73,24 +68,32 @@
>  (W)	add (1)		dst.6:ud	R0_TGIDY	y	;\
>  (W)	mov (1)		dst.7:ud	(width - 1):ud		;\
>  
> -#if GFX_VER < 2000
> +#define SET_SHARED_A64_ADDR(dst, y)				\
> +(W)	mul(1)		dst.0:ud TGT_WIDTH:ud y			;\
> +(W)	add(1)		dst.0:uq TGT_ADDRESS:uq dst.0:ud	;\
> +
> +#define SET_THREAD_A64_ADDR(dst, x, y)				\
> +(W)	shl(1)		dst.0:ud TGID_X:ud 2:ud			;\
> +(W)	add(1)		dst.0:ud dst.0:ud x:ud			;\
> +(W)	add(1)		dst.1:ud TGID_Y:ud y			;\
> +(W)	mad(1)		dst.0:ud dst.0:ud dst.1:ud TGT_WIDTH:ud	;\
> +(W)	add(1)		dst.0:uq TGT_ADDRESS:uq dst.0:ud	;\
> +
> +#if GFX_VER < 1260
>  #define SET_SHARED_SPACE_ADDR(dst, y, width) SET_SHARED_MEDIA_BLOCK_MSG_HDR(dst, y, width)
>  #define SET_THREAD_SPACE_ADDR(dst, x, y, width) SET_THREAD_MEDIA_BLOCK_MSG_HDR(dst, x, y, width)
>  #define LOAD_SPACE_DW(dst, src) send.dc1 (1)	dst	src	src1_null 0x0	0x2190000
>  #define STORE_SPACE_DW(dst, src) send.dc1 (1)	null	dst	src1_null 0x0	0x40A8000
> +#elif GFX_VER < 3500
> +#define SET_SHARED_SPACE_ADDR(dst, y, width) SET_SHARED_A64_ADDR(dst, y)
> +#define SET_THREAD_SPACE_ADDR(dst, x, y, width) SET_THREAD_A64_ADDR(dst, x, y)
> +#define LOAD_SPACE_DW(dst, src) send.ugm(1)	dst src null:0 0x0 0x02128580 // load.ugm.d32x1t.a64.uc.uc
> +#define STORE_SPACE_DW(dst, src) send.ugm(1)	null dst src:1 0x0 0x02028584 // store.ugm.d32x1t.a64.uc.uc

With this one I see regression on BMG in xe_exec_store@long-shader-bb-check

--
Zbigniew

>  #else
>  #define SET_SHARED_SPACE_ADDR(dst, y, width) SET_SHARED_MEDIA_A2DBLOCK_PAYLOAD(dst, y, width)
>  #define SET_THREAD_SPACE_ADDR(dst, x, y, width) SET_THREAD_MEDIA_A2DBLOCK_PAYLOAD(dst, x, y, width)
> -#if GFX_VER < 3000
> -#define LOAD_SPACE_DW(dst, src) send.tgm (1)	dst	src	null:0	0x0	0x62120003 // load_block2d.tgm.d32.a32.uc.uc  bti[0][A]
> -#define STORE_SPACE_DW(dst, src) send.tgm (1)	null	dst	null:0	0x0	0x64020007 // store_block2d.tgm.d32.a32.uc.uc  bti[0][A]
> -#elif GFX_VER < 3500
> -#define LOAD_SPACE_DW(dst, src) send.ugm (1)	dst	src	null:0	0x0	0x2120003
> -#define STORE_SPACE_DW(dst, src) send.ugm (1)	null	dst	src:1	0x0	0x2020007
> -#else
>  #define LOAD_SPACE_DW(dst, src) sendg.ugm (1)	dst	src:1	null:0	0x28003
>  #define STORE_SPACE_DW(dst, src) sendg.ugm (1)	null	dst:1	src:1	0x28007
>  #endif
> -#endif
>  
>  #endif
> diff --git a/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
> index e6427b5604ba..c9fe9299f4b4 100644
> --- a/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
> +++ b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS 574b0a8fc7663205d08a40fd01652d70
> +#define MD5_SUM_IGA64_ASMS 82ceedbb00ad1173e89c377f82308aa5
>  
>  struct iga64_template const iga64_code_store_sr0_0[] = {
>  	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
> @@ -21,29 +21,14 @@ struct iga64_template const iga64_code_store_sr0_0[] = {
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 3000, .size = 52, .code = (const uint32_t []) {
> -		0x00000961, 0x05050220, 0x00007000, 0x00000000,
> -		0x80000961, 0x04050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0x00000000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x00032031, 0x00000000, 0xf00e040c, 0x0080050c,
> -		0x80000001, 0x00010000, 0x20000000, 0x00000000,
> -		0x80000001, 0x00010000, 0x30000000, 0x00000000,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>  		0x00000961, 0x05050220, 0x00007000, 0x00000000,
> -		0x800c0961, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0x00000000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x00032031, 0x00000000, 0xd00e0494, 0x04800000,
> +		0x80000969, 0x04058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> +		0x80000040, 0x04158220, 0x02000064, 0x00000000,
> +		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> +		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> +		0x00032031, 0x00000000, 0xfb08040c, 0x00a0050c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> index 43456394cbe7..487ad05a536d 100644
> --- a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> +++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS de3b163fb8cc6ec55849b525ab10fcf8
> +#define MD5_SUM_IGA64_ASMS dc081820057b9eaf6c22813911184246
>  
>  struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
>  	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
> diff --git a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
> index a5bc7f1495ad..925f5c1ddf48 100644
> --- a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
> +++ b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS 31aabb33d87acd0369d32ac8d6696a7c
> +#define MD5_SUM_IGA64_ASMS 7ab259658d8ab9850883dc009a65bb42
>  
>  struct iga64_template const iga64_code_xe_l2_prefetch_fault_prefetch[] = {
>  	{ .gfx_ver = 3500, .size = 28, .code = (const uint32_t []) {
> 
> -- 
> 2.55.0
> 
