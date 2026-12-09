Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9910606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 08:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m2Dvqbjr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C83610E11B;
	Wed,  9 Dec 2026 08:08:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28BBD10E11B
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 08:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796803644; x=1828339644;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=2xBul6hxg72Teq0vj3gE1xf+ock9T8GjRNtXxUiLhuc=;
 b=m2DvqbjrSLlTdtLqSh23F8gftvJUKoMBNHmzSNL3lBiErA/45k7/26l6
 9HYXuIfONRmg/7DcQUnM+WYF5TIeXOygHUovi2+N0ukk/3/wzexN/T0qo
 94pdai3xKExgnGduNR01sFSEY9m0q7GX1J7wuijhPlF6Y6CDGMXAgipGE
 Q0BSxWVE6jbKEnIUtmEi0mSR1y/bRK6a9ZmQJwjel1LuMseo9tZjsTmf3
 qsvc0rdG5/lpeksdHPvYoaN2cMnzvdw57ZA75BNdhCQEwyYRqHbbiT/Hi
 So2ACo/GapKHCflJsWPovz4XSotax8VgZ+77GWBqyv9qn4fYDtbF+Sc/b w==;
X-CSE-ConnectionGUID: jgS5UvJDSKi7TRmRarsAtA==
X-CSE-MsgGUID: R/luSqXiRXKi2Tgw4omNyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5691785"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5691785"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:07:24 -0800
X-CSE-ConnectionGUID: REs+4X72Qdmdn70L185T9Q==
X-CSE-MsgGUID: I1mqblibQuy5tkLYXOHs2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14982153"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.26])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:07:23 -0800
Date: Wed, 9 Dec 2026 09:07:19 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 7/8] tests/intel/xe_exec_sip: add out-of-band exception
 tests
Message-ID: <jfu6rpct6avb5kocly3bx3324pdpapb7mocmulq7yhegzzcky7@4uktpuyqf3kn>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
 <20261207-xe_exec_sip_xe3p-v1-7-245f870905be@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-7-245f870905be@intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:44:38PM +0100, Andrzej Hajda wrote:
> Five functional tests exercising hardware support for out-of-band
> access exception handling.
> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> ---
>  tests/intel/xe_exec_sip.c                   | 75 ++++++++++++++++++++++++++++-
>  tests/intel/xe_exec_sip.c.gen.iga64_codes.c | 15 +++++-
>  2 files changed, 87 insertions(+), 3 deletions(-)
> 
> diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
> index d657665ea1c8..46cd33cd337a 100644
> --- a/tests/intel/xe_exec_sip.c
> +++ b/tests/intel/xe_exec_sip.c
> @@ -40,17 +40,25 @@ enum shader_type {
>  	SHADER_INV_INSTR_THREAD_ENABLED,
>  	SHADER_INV_INSTR_WALKER_ENABLED,
>  	SHADER_WRITE,
> +	SHADER_OOB_EXCEPTION_DISABLED,
> +	SHADER_OOB_EXCEPTION_THREAD_ENABLED,
> +	SHADER_OOB_EXCEPTION_MODE_ENABLED,
>  };
>  
>  enum sip_type {
>  	SIP_INV_INSTR,
>  	SIP_NULL,
> +	SIP_OOB,
>  };
>  
>  /* Control Register cr0.1 bits for exception handling */
> +#define OOB_ENABLE BIT(11)
>  #define ILLEGAL_OPCODE_ENABLE BIT(12)
> +#define OOB_STATUS BIT(27)
>  #define ILLEGAL_OPCODE_STATUS BIT(28)
>  
> +#define STATE_COMPUTE_MODE_ENABLE_OOB BIT(7)
> +
>  static struct intel_buf *
>  create_fill_buf(int fd, int width, int height, uint8_t color)
>  {
> @@ -70,14 +78,25 @@ create_fill_buf(int fd, int width, int height, uint8_t color)
>  	return buf;
>  }
>  
> +static void emit_trigger_oob_exception(struct gpgpu_shader *shdr)
> +{
> +	igt_require(shdr->gfx_ver >= 3500);
> +	emit_iga64_code(shdr, oob_exception, R"(
> +(W)	mov(1)		a0.0:uw		0xfffe:uw
> +(W)	mov(1)		r[a0.0]:uw	0:uw
> +	)");
> +}
> +
>  static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
>  {
>  	static struct gpgpu_shader *shader;
> -	uint32_t expected_cr0_bit;
> +	uint32_t expected_cr0_bit, bad;
>  
>  	shader = gpgpu_shader_create(fd);
>  	if (shader_type == SHADER_INV_INSTR_WALKER_ENABLED)
>  		shader->illegal_opcode_exception_enable = true;
> +	else if (shader_type == SHADER_OOB_EXCEPTION_MODE_ENABLED)
> +		shader->exceptions |= STATE_COMPUTE_MODE_ENABLE_OOB;
>  
>  	gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
>  
> @@ -105,6 +124,17 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
>  		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 0, 0,
>  						 ILLEGAL_OPCODE_STATUS, ILLEGAL_OPCODE_STATUS);
>  		break;
> +	case SHADER_OOB_EXCEPTION_THREAD_ENABLED:
> +		gpgpu_shader__set_exception(shader, OOB_ENABLE);
> +		__attribute__ ((fallthrough));
> +	case SHADER_OOB_EXCEPTION_DISABLED:
> +	case SHADER_OOB_EXCEPTION_MODE_ENABLED:
> +		gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
> +		bad = (shader_type == SHADER_OOB_EXCEPTION_DISABLED) ? OOB_ENABLE : 0;
> +		gpgpu_shader__write_on_exception(shader, 1, 0, 0, OOB_ENABLE, bad);
> +		emit_trigger_oob_exception(shader);
> +		gpgpu_shader__write_on_exception(shader, 2, 0, 0, OOB_STATUS, OOB_STATUS);
> +		break;
>  	}
>  
>  	gpgpu_shader__eot(shader);
> @@ -128,6 +158,10 @@ static struct gpgpu_shader *get_sip(int fd, enum sip_type sip_type, unsigned int
>  		/* skip invalid instruction */
>  		gpgpu_shader__increase_aip(sip, 16);
>  		break;
> +	case SIP_OOB:
> +		gpgpu_shader__write_dword(sip, SIP_CANARY, y_offset);
> +		gpgpu_shader__write_on_exception(sip, 1, 0, y_offset, OOB_STATUS, 0);
> +		break;
>  	default:
>  		break;
>  	}
> @@ -214,7 +248,8 @@ static void check_buf(int fd, uint32_t handle, int width, int height, int thread
>  	else
>  		igt_assert_eq(invalidinstr_count, 0);
>  
> -	if (sip_type == SIP_INV_INSTR && shader_type != SHADER_INV_INSTR_DISABLED)
> +	if ((sip_type == SIP_INV_INSTR && shader_type != SHADER_INV_INSTR_DISABLED) ||
> +	    (sip_type == SIP_OOB && shader_type != SHADER_OOB_EXCEPTION_DISABLED))
>  		igt_assert_f(thread_count == sip_count,
>  			     "Thread and SIP count mismatch, %d != %d\n",
>  			     thread_count, sip_count);
> @@ -255,6 +290,24 @@ xe_sysfs_get_job_timeout_ms(int fd, struct drm_xe_engine_class_instance *eci)
>   * SUBTEST: invalidinstr-walker-enabled
>   * Description: Verify that we enter SIP after running into an invalid instruction
>   *              when exception is enabled from COMPUTE_WALKER.
> + *
> + * SUBTEST: oob-exception-disabled-nosip
> + * Description: Check if an out-of-band access switches OOB status bit.
> + *
> + * SUBTEST: oob-exception-disabled-sip
> + * Description: Check if an out-of-band access does not trigger SIP if OOB exception not enabled.
> + *
> + * SUBTEST: oob-exception-thread-enabled-nosip
> + * Description: Check if an out-of-band access does not try to trigger SIP if the SIP is not present
> + *              but OOB exception is enabled.
> + *
> + * SUBTEST: oob-exception-thread-enabled-sip
> + * Description: Check if an out-of-band access triggers SIP if OOB exception is enabled
> + *              by EU thread.
> + *
> + * SUBTEST: oob-exception-mode-enabled-sip
> + * Description: Check if an out-of-band access triggers SIP if OOB exception is enabled
> + *              by STATE_COMPUTE_MODE command.
>   */
>  static void test_sip(enum shader_type shader_type, enum sip_type sip_type,
>  		     struct drm_xe_engine_class_instance *eci, uint32_t flags)
> @@ -337,6 +390,24 @@ int igt_main()
>  	test_render_and_compute("invalidinstr-walker-enabled", fd, eci)
>  		test_sip(SHADER_INV_INSTR_WALKER_ENABLED, SIP_INV_INSTR, eci, 0);
>  
> +	test_render_and_compute("oob-exception-disabled-nosip", fd, eci)
> +		test_sip(SHADER_OOB_EXCEPTION_DISABLED, SIP_NULL, eci, 0);
> +
> +	test_render_and_compute("oob-exception-disabled-sip", fd, eci)
> +		test_sip(SHADER_OOB_EXCEPTION_DISABLED, SIP_OOB, eci, 0);
> +
> +	test_render_and_compute("oob-exception-thread-enabled-nosip", fd, eci) {
> +		igt_skip_on_f(igt_run_in_simulation(),
> +			      "Simulation does not support EU thread hang\n");
> +		test_sip(SHADER_OOB_EXCEPTION_THREAD_ENABLED, SIP_NULL, eci, 0);
> +	}
> +
> +	test_render_and_compute("oob-exception-thread-enabled-sip", fd, eci)
> +		test_sip(SHADER_OOB_EXCEPTION_THREAD_ENABLED, SIP_OOB, eci, 0);
> +
> +	test_render_and_compute("oob-exception-mode-enabled-sip", fd, eci)
> +		test_sip(SHADER_OOB_EXCEPTION_MODE_ENABLED, SIP_OOB, eci, 0);
> +
>  	igt_fixture()
>  		drm_close_driver(fd);
>  }
> diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> index 98ef25c3fbdd..5c3a7851304a 100644
> --- a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> +++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS 446091a941789fe807f9a07ba45a7855
> +#define MD5_SUM_IGA64_ASMS 455f26a95f552163a71eac70cf8cbd3f
>  
>  struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
>  	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
> @@ -15,3 +15,16 @@ struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
>  		0x80000101, 0x00010000, 0x00000000, 0x00000000,
>  	}}
>  };
> +
> +struct iga64_template const iga64_code_oob_exception[] = {
> +	{ .gfx_ver = 1250, .size = 12, .code = (const uint32_t []) {
> +		0x80000061, 0x10014110, 0x00000000, 0xfffefffe,
> +		0x80000961, 0x00014118, 0x00000000, 0x00000000,
> +		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> +	}},
> +	{ .gfx_ver = 0, .size = 12, .code = (const uint32_t []) {
> +		0x80000061, 0x10014110, 0x00000000, 0xfffefffe,
> +		0x80000161, 0x00014118, 0x00000000, 0x00000000,
> +		0x80000101, 0x00010000, 0x00000000, 0x00000000,
> +	}}
> +};
> 
> -- 
> 2.55.0
> 
