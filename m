Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1C4606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 15:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZ0WuqmW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3BF410E9DD;
	Tue, 22 Dec 2026 15:53:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E1C310E93E
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 15:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797954763; x=1829490763;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=KxR4gdN7wqF6ce5CjvfGVkNFcjAAghHHl+6KYN9MvzE=;
 b=ZZ0WuqmWIPepdY7nf4kLWl5NwUN3h7QvJS9/LPnKQW9eofF8f49yUf+u
 rz9v9IWU04QStMv5nErNoyiipoWXcGq2Vc4paFQv4uAUoQRpehbDbuwqD
 Na5gNN7FkEPzxQGsKxkIHFPkUIiWSohAQqEYmzdlBRMu4XZ/H4bfa2hil
 svbQgyvpuGNZlehP4fLApvaVu0jX3SJj6DbJ6/u/A5B3fDryJznI+XxPf
 vgeBjYRsd2hOJ+oF0E7ButTVMqrJByvLG+HNQrIv4z5j7D5ezRCj3pURy
 NBophBzNFH1r7VY9JxriNewucY8GManqaUfSAJC4XFdC+Vyun/JHsd51i Q==;
X-CSE-ConnectionGUID: ylxGds6NRBmBzAIIVDMhtw==
X-CSE-MsgGUID: M7oWSG2vT82wFbuboR+ykA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6988404"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6988404"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:52:43 -0800
X-CSE-ConnectionGUID: ChmR2WO8Q6eo7QlBTs5rew==
X-CSE-MsgGUID: jMJC4Y4UQQGM3udhYq/tXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18955348"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:52:41 -0800
Date: Tue, 22 Dec 2026 16:52:38 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jia Yao <jia.yao@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>
Subject: Re: [PATCH v3] tests/intel: Add per-client async strided-copy repro
Message-ID: <oxrpj2thybdygbbamrcrpoxoiuei2zglai23np7c6wbff5otev@rtke3w7ssnea>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jia Yao <jia.yao@intel.com>, igt-dev@lists.freedesktop.org, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>
References: <20261030212158.1394329-1-jia.yao@intel.com>
 <20261217192003.2355146-1-jia.yao@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217192003.2355146-1-jia.yao@intel.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jia,
On 2026-12-17 at 19:19:58 +0000, Jia Yao wrote:
> Add a focused native DG2 int16-stride1 IGT case using the
> embedded NEO kernel.
> 
> Set and verify Wa_22013059131 userspace ownership through the per-client
> context-creation UAPI before submitting work. Document the only subtest
> in the generated i915 testplan.
> 
> v2:
> - Add copyright and SPDX metadata; sort headers and add the old-style
>   IGT description. (Kamil)
> - Keep the test registered in alphabetical order. (Kamil)
> - Submit the original shader 32 times per invocation to reproduce a
>   100% HANG rate without the WA; a single submission showed a 25% rate.
>   (Joonas)
> - Keep the shader as readable inline IGA and check in the generated
>   fallback so CI builds do not require iga64. Preserve the captured
>   DG2 shader bytes.
> 
> v3:
> - Rebase on current master and adapt to the updated interface descriptor
>   API.
> - Fail the test if i915 reset stats show a GPU reset during the workload.
> 
> Signed-off-by: Jia Yao <jia.yao@intel.com>
> ---
>  lib/meson.build                               |   8 +-
>  scripts/generate_iga64_codes                  |   6 +-

+cc Andrzej Hajda
Andrzej Hajda <andrzej.hajda@intel.com>

>  tests/intel/gem_async_strided_copy.c          | 503 ++++++++++++++++++
>  tests/intel/gem_async_strided_copy_shader.c   | 473 ++++++++++++++++
>  ...nc_strided_copy_shader.c.gen.iga64_codes.c | 118 ++++
>  tests/meson.build                             |   2 +
>  6 files changed, 1106 insertions(+), 4 deletions(-)
>  create mode 100644 tests/intel/gem_async_strided_copy.c
>  create mode 100644 tests/intel/gem_async_strided_copy_shader.c
>  create mode 100644 tests/intel/gem_async_strided_copy_shader.c.gen.iga64_codes.c
> 
> diff --git a/lib/meson.build b/lib/meson.build
> index c34917bf2..2aa22ea6f 100644
> --- a/lib/meson.build
> +++ b/lib/meson.build
> @@ -284,7 +284,13 @@ lib_version = vcs_tag(input : 'version.h.in', output : 'version.h',
>  		      fallback : 'NO-GIT',
>  		      command : vcs_command )
>  
> -iga64_assembly_sources = [ 'gpgpu_shader.c', 'gpgpu_fill.c', '../tests/intel/xe_exec_sip.c', '../tests/intel/xe_prefetch_fault.c']
> +iga64_assembly_sources = [
> +	'../tests/intel/gem_async_strided_copy_shader.c',
> +	'gpgpu_shader.c',
> +	'gpgpu_fill.c',
> +	'../tests/intel/xe_exec_sip.c',
> +	'../tests/intel/xe_prefetch_fault.c',
> +]
>  libiga64_asms = static_library('iga64_asms',
>  	iga64_assembly_sources,
>  	include_directories: inc,
> diff --git a/scripts/generate_iga64_codes b/scripts/generate_iga64_codes
> index e07065db9..10a1a7a4d 100755
> --- a/scripts/generate_iga64_codes
> +++ b/scripts/generate_iga64_codes
> @@ -49,7 +49,7 @@ done < <(objcopy --dump-section .iga64_assembly=/dev/stdout $OBJ /dev/null)
>  
>  # check if we need to recompile - checksum difference and compiler present
>  MD5_ASMS="$(md5sum <<< "$(< $IGT_SRCDIR/lib/iga64_macros.h) ${ASMS[@]}" | cut -b1-32)"
> -MD5_PRE="$(grep -Po '(?<=^#define MD5_SUM_IGA64_ASMS )\S{32,32}' $INPUT 2>/dev/null)"
> +MD5_PRE="$(grep -Po '(?<=^#define MD5_SUM_IGA64_ASMS )\(?\K[[:xdigit:]]{32}' $INPUT 2>/dev/null)"
>  
>  if [ "$MD5_ASMS" = "$MD5_PRE" -a "${FORCE_IGA64_REBUILD:-0}" = "0" ]; then
>      warn "INFO: iga64 assemblies not changed, reusing pre-compiled file $INPUT."
> @@ -92,7 +92,7 @@ cat <<-EOF >$OUTPUT
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS $MD5_ASMS
> +#define MD5_SUM_IGA64_ASMS ($MD5_ASMS)
>  EOF
>  
>  # Compiles assembly to binary representation sent to stdout.
> @@ -123,7 +123,7 @@ for asm in "${ASMS[@]}"; do
>              die "Assembly for $asm_name.$gen_name contains instruction which compiles to $d, conflicts with IGA64_ARG0/mask $IGA64_ARG0/$IGA64_ARG_MASK\ncmd: $cmd"
>          done
>          SHOW_CMD=1 compile_iga64 > "$WD/$asm_name.$gen_name.bin" || die "Cannot write to $WD/$asm_name.$gen_name.bin"
> -        code="$(hexdump -v -e '"\t\t" 4/4 "0x%08x, " "\n"' $WD/$asm_name.$gen_name.bin)"
> +        code="$(hexdump -v -e '"\t\t" 7/4 "0x%08x, " "\n"' $WD/$asm_name.$gen_name.bin)"
>          [ "$cur_code" = "NONE" ] && cur_code="$code"
>          [ "$cur_code" != "$code" ] && {
>              echo -e "\t{ .gfx_ver = $cur_ver, .size = $(dword_count "$cur_code"), .code = (const uint32_t []) {\n$cur_code\n\t}}," >>$OUTPUT
> diff --git a/tests/intel/gem_async_strided_copy.c b/tests/intel/gem_async_strided_copy.c
> new file mode 100644
> index 000000000..517373c60
> --- /dev/null
> +++ b/tests/intel/gem_async_strided_copy.c
> @@ -0,0 +1,503 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + *
> + * Native DG2 reproduction of the CTS int16/stride=1 case using the
> + * inline IGA-assembled NEO kernel. The batch is emitted by IGT; no OpenCL API or
> + * runtime-compiled program is used.
> + */
> +
> +/**
> + * TEST: Native async strided-copy reproduction with configurable WA ownership
> + * Category: Core
> + * Mega feature: Compute
> + * Sub-category: Async strided copy
> + * Functionality: SLM and global-memory data movement
> + * Description: Reproduce the CTS int16 stride-one global-to-local copy using
> + *              the inline IGA-assembled NEO kernel. Set
> + *              IGT_ASYNC_STRIDED_COPY_KEEP_WA=1 to leave Wa_22013059131
> + *              kernel-owned; otherwise the test assigns it to userspace.
> + *
> + * SUBTEST: int16-stride1
> + * Description: Submit the 579-workgroup int16 stride-one workload 32 times
> + *              and validate the output.
> + * Test category: functionality test
> + * GPU requirement: DG2-G11; default mode requires the per-client WA UAPI
> + */
> +
> +#include <errno.h>
> +#include <stdbool.h>
> +#include <stddef.h>
> +#include <stdint.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/mman.h>
> +#include <unistd.h>
> +
> +#include "gpu_cmds.h"
> +#include "gpgpu_shader.h"
> +#include "igt.h"
> +#include "i915/gem.h"
> +#include "i915/gem_context.h"
> +#include "i915/gem_engine_topology.h"
> +#include "i915/intel_memory_region.h"
> +#include "intel_bufops.h"
> +#include "intel_ctx.h"
> +
> +struct gpgpu_shader *gem_async_strided_copy_shader_create(int fd);
> +
> +#ifndef I915_CONTEXT_PARAM_WA_22013059131
> +#define I915_CONTEXT_PARAM_WA_22013059131 0x10
> +#endif
> +
> +#define WORK_ITEMS_PER_GROUP 170
> +#define GROUP_COUNT 579
> +#define DISPATCH_COUNT 32
> +#define ITEM_BYTES (3 * 16 * sizeof(uint32_t))
> +#define GROUP_BYTES (WORK_ITEMS_PER_GROUP * ITEM_BYTES)
> +#define INPUT_BYTES ((uint64_t)GROUP_COUNT * GROUP_BYTES)
> +/* One group's 32640-byte SLM payload fits in the 32 KiB userspace WA cap. */
> +#define SLM_SIZE_ENCODING_32K 6
> +#define PREFERRED_SLM_SIZE_96K 0xc
> +#define SIMD_WIDTH 8
> +#define PAGE_SIZE 4096
> +#define BATCH_STATE_SPLIT 2048
> +#define RAW_SURFACE_TYPE_FORMAT 0x87fdc000
> +#define CTS_CROSS_THREAD_BYTES 96
> +#define CTS_INLINE_BYTES 32
> +#define CTS_LOCAL_ID_BYTES_PER_THREAD 96
> +#define DG2_MAX_FRONTEND_THREADS 1024
> +#define IDD_DISPATCH_SIZE_4 (1u << 26)
> +#define IDD_ONE_BARRIER (1u << 28)
> +
> +/* Byte layout of the captured kernel's cross-thread payload, not a C API. */
> +struct neo_cross_thread {
> +	uint32_t global_offset[3];
> +	uint32_t enqueued_local_size[3];
> +	uint64_t slm_offset;
> +	uint64_t src_address;
> +	uint64_t dst_address;
> +	uint32_t copies_per_group;
> +	uint32_t copies_per_item;
> +	uint32_t stride;
> +	uint32_t reserved0[2];
> +	uint32_t local_size[3];
> +	uint32_t reserved1[4];
> +};
> +
> +_Static_assert(sizeof(struct neo_cross_thread) == CTS_CROSS_THREAD_BYTES, "payload size");
> +_Static_assert(offsetof(struct neo_cross_thread, enqueued_local_size) == 12, "enqueued size");
> +_Static_assert(offsetof(struct neo_cross_thread, slm_offset) == 24, "SLM offset");
> +_Static_assert(offsetof(struct neo_cross_thread, src_address) == CTS_INLINE_BYTES, "inline end");
> +_Static_assert(offsetof(struct neo_cross_thread, dst_address) == 40, "destination address");
> +_Static_assert(offsetof(struct neo_cross_thread, copies_per_group) == 48, "group copy count");
> +_Static_assert(offsetof(struct neo_cross_thread, copies_per_item) == 52, "item copy count");
> +_Static_assert(offsetof(struct neo_cross_thread, stride) == 56, "copy stride");
> +_Static_assert(offsetof(struct neo_cross_thread, local_size) == 68, "local size");
> +
> +static uint32_t add_raw_buffer_surface(struct intel_bb *ibb,
> +				       struct intel_buf *buf,
> +				       uint64_t size,
> +				       bool writable)
> +{
> +	uint32_t *surface;
> +	uint32_t offset;
> +	uint64_t size_minus_one = size - 1;
> +	uint64_t address;
> +	uint32_t width_minus_one, height_minus_one, depth_minus_one;
> +
> +	igt_assert_eq(size & 3, 0);
> +	igt_assert(size_minus_one < (1ull << 32));
> +	width_minus_one = size_minus_one & 0x7f;
> +	height_minus_one = (size_minus_one >> 7) & 0x3fff;
> +	depth_minus_one = (size_minus_one >> 21) & 0x7ff;
> +	intel_bb_ptr_align(ibb, 64);
> +	offset = intel_bb_offset(ibb);
> +	surface = intel_bb_ptr(ibb);
> +	memset(surface, 0, 64);
> +	intel_bb_ptr_add(ibb, 64);
> +
> +	/* DG2 RENDER_SURFACE_STATE: linear SURFTYPE_BUFFER + RAW format. */
> +	surface[0] = RAW_SURFACE_TYPE_FORMAT;
> +	surface[1] = 0x06000000; /* Same MOCS setting as the existing Gen12 compute path. */
> +	surface[2] = width_minus_one | (height_minus_one << 16);
> +	surface[3] = depth_minus_one << 21;
> +	surface[5] = 2u << 16; /* DG2 NEO buffer-surface L1 policy: WB. */
> +	address = intel_bb_offset_reloc(ibb, buf->handle,
> +					I915_GEM_DOMAIN_RENDER,
> +					writable ? I915_GEM_DOMAIN_RENDER : 0,
> +					offset + 8 * sizeof(uint32_t),
> +					buf->addr.offset);
> +	surface[8] = address;
> +	surface[9] = address >> 32;
> +
> +	return offset;
> +}
> +
> +static void configure_neo_idd(struct xehp_interface_descriptor_data *idd,
> +			      unsigned int threads_in_group)
> +{
> +	uint32_t *dw = (uint32_t *)idd;
> +
> +	idd->desc2.single_program_flow = 0;
> +	/* gen125.xml: DW5[27:26] = dispatch size, DW5[30:28] = barrier count.
> +	 * xehp_media.h does not fully describe these fields on DG2.
> +	 */
> +	dw[5] = threads_in_group |
> +		(SLM_SIZE_ENCODING_32K << 16) |
> +		IDD_DISPATCH_SIZE_4 | IDD_ONE_BARRIER;
> +	dw[6] = PREFERRED_SLM_SIZE_96K;
> +}
> +
> +static void opt_out_of_wa_22013059131(int fd)
> +{
> +	struct drm_i915_gem_context_create_ext_setparam setparam = {
> +		.base = {
> +			.name = I915_CONTEXT_CREATE_EXT_SETPARAM,
> +		},
> +		.param = {
> +			.ctx_id = 0,
> +			.size = 0,
> +			.param = I915_CONTEXT_PARAM_WA_22013059131,
> +			.value = 1,
> +		},
> +	};
> +	struct drm_i915_gem_context_param getparam = {
> +		.ctx_id = 0,
> +		.size = 0,
> +		.param = I915_CONTEXT_PARAM_WA_22013059131,
> +	};
> +	uint32_t probe_ctx;
> +
> +	/*
> +	 * The UAPI is per DRM client and must be latched before any context on
> +	 * this fd is submitted.  This parameter is creation-time-only, so use a
> +	 * temporary context to opt the whole client out before creating the CCS
> +	 * context used by the test.  Value 1 assigns bit15 handling to userspace.
> +	 */
> +	gem_context_require_param(fd, setparam.param.param);
> +	probe_ctx = gem_context_create_ext(fd,
> +					   I915_CONTEXT_CREATE_FLAGS_USE_EXTENSIONS,
> +					   to_user_pointer(&setparam));
> +	gem_context_destroy(fd, probe_ctx);
> +	gem_context_get_param(fd, &getparam);
> +	igt_assert_eq_u64(getparam.value, 1);
> +	igt_info("Wa_22013059131 ownership: userspace (per DRM client)\n");
> +}
> +
> +static uint32_t copy_pattern(uint32_t index)
> +{
> +	/* Odd multiplication is bijective modulo 2^32: every dword is unique. */
> +	return (index * 0x9e3779b1u) ^ 0xa5a5a5a5u;
> +}
> +
> +static void init_buffer(struct intel_buf *buf, bool poison)
> +{
> +	uint32_t *map = intel_buf_device_map(buf, true);
> +
> +	igt_assert(map != MAP_FAILED);
> +	for (uint32_t i = 0; i < INPUT_BYTES / sizeof(*map); i++)
> +		map[i] = poison ? ~copy_pattern(i) : copy_pattern(i);
> +	/* WC stores must reach memory before submission. */
> +	asm volatile("sfence" ::: "memory");
> +	intel_buf_unmap(buf);
> +}
> +
> +static void check_output(struct intel_buf *buf)
> +{
> +	uint32_t *map = intel_buf_device_map(buf, false);
> +	uint32_t i, actual = 0;
> +
> +	igt_assert(map != MAP_FAILED);
> +	for (i = 0; i < INPUT_BYTES / sizeof(*map); i++) {
> +		actual = map[i];
> +		if (actual != copy_pattern(i))
> +			break;
> +	}
> +	intel_buf_unmap(buf);
> +	igt_assert_f(i == INPUT_BYTES / sizeof(*map),
> +		     "Output mismatch at byte %u: expected 0x%08x, got 0x%08x\n",
> +		     i * (unsigned int)sizeof(*map), copy_pattern(i), actual);
> +}
> +
> +static void get_reset_stats(int fd, uint32_t ctx_id,
> +			    struct drm_i915_reset_stats *stats)
> +{
> +	*stats = (struct drm_i915_reset_stats) {
> +		.ctx_id = ctx_id,
> +	};
> +	igt_assert_f(drmIoctl(fd, DRM_IOCTL_I915_GET_RESET_STATS, stats) == 0,
> +		     "Failed to query i915 reset stats: %s\n", strerror(errno));
> +}
> +
> +static void check_for_gpu_reset(int fd, uint32_t ctx_id,
> +				const struct drm_i915_reset_stats *before)
> +{
> +	struct drm_i915_reset_stats after;
> +
> +	get_reset_stats(fd, ctx_id, &after);
> +	igt_assert_f(after.reset_count == before->reset_count &&
> +		     after.batch_active == before->batch_active &&
> +		     after.batch_pending == before->batch_pending,
> +		     "GPU reset detected: reset_count %u->%u, context batch_active "
> +		     "%u->%u, batch_pending %u->%u\n",
> +		     before->reset_count, after.reset_count,
> +		     before->batch_active, after.batch_active,
> +		     before->batch_pending, after.batch_pending);
> +}
> +
> +static void fill_cross_thread_data(struct neo_cross_thread *data,
> +				   const struct intel_buf *src,
> +				   const struct intel_buf *dst)
> +{
> +	memset(data, 0, sizeof(*data));
> +	data->local_size[0] = WORK_ITEMS_PER_GROUP;
> +	data->local_size[1] = 1;
> +	data->local_size[2] = 1;
> +	memcpy(data->enqueued_local_size, data->local_size, sizeof(data->local_size));
> +	data->src_address = src->addr.offset;
> +	data->dst_address = dst->addr.offset;
> +	data->copies_per_group = WORK_ITEMS_PER_GROUP * 3;
> +	data->copies_per_item = 3;
> +	data->stride = 1;
> +}
> +
> +static void populate_neo_local_ids(uint8_t *payload,
> +				   unsigned int thread_count,
> +				   unsigned int work_items)
> +{
> +	unsigned int thread, lane;
> +
> +	memset(payload, 0, thread_count * CTS_LOCAL_ID_BYTES_PER_THREAD);
> +	for (thread = 0; thread < thread_count; thread++) {
> +		uint8_t *record = payload + thread * CTS_LOCAL_ID_BYTES_PER_THREAD;
> +
> +		for (lane = 0; lane < SIMD_WIDTH; lane++) {
> +			uint16_t local_x = (thread * SIMD_WIDTH + lane) % work_items;
> +
> +			memcpy(record + lane * sizeof(local_x), &local_x,
> +			       sizeof(local_x));
> +		}
> +	}
> +}
> +
> +static void emit_neo_cfe_state(struct intel_bb *ibb)
> +{
> +	/* NEO XeHPG preamble: one walker, normal overdispatch, no scratch. */
> +	intel_bb_out(ibb, XEHP_CFE_STATE | 4);
> +	intel_bb_out(ibb, 0);
> +	intel_bb_out(ibb, 0);
> +	intel_bb_out(ibb, (DG2_MAX_FRONTEND_THREADS << 16) | (2u << 14));
> +	intel_bb_out(ibb, 0);
> +	intel_bb_out(ibb, 0);
> +}
> +
> +static void emit_neo_compute_mode_state(struct intel_bb *ibb)
> +{
> +	/* NEO DG2 dispatch sets requiresCoherency=false and programs only the
> +	 * ForceNonCoherent mask, selecting FORCE_GPU_NON_COHERENT (2).
> +	 */
> +	intel_bb_out(ibb, XEHP_STATE_COMPUTE_MODE);
> +	intel_bb_out(ibb, 0x00180010);
> +}
> +
> +static void emit_sba_with_indirect_base(struct intel_bb *ibb)
> +{
> +	uint32_t sba_offset = intel_bb_offset(ibb);
> +	uint64_t ibb_vma = intel_bb_get_object_offset(ibb, ibb->handle);
> +	uint32_t *sba;
> +
> +	igt_assert_neq_u64(ibb_vma, INTEL_BUF_INVALID_ADDRESS);
> +	igt_assert_eq(ibb_vma & 0xfff, 0);
> +	xehp_emit_state_base_address(ibb);
> +
> +	/* XeHPG resolves ComputeWalker indirect-data offsets from General State
> +	 * Base Address. Match NEO's internal-heap MOCS; SBA DW8/9 are reserved
> +	 * on this platform.
> +	 */
> +	sba = intel_bb_ptr_get(ibb, sba_offset);
> +	sba[1] = lower_32_bits(ibb_vma) | BASE_ADDRESS_MODIFY | (2u << 4);
> +	sba[2] = upper_32_bits(ibb_vma);
> +}
> +
> +static void emit_neo_cts_walker(struct intel_bb *ibb,
> +				struct xehp_interface_descriptor_data *idd,
> +				uint32_t indirect_offset,
> +				uint32_t indirect_bytes,
> +				uint32_t group_count,
> +				uint32_t work_items,
> +				const struct neo_cross_thread *data)
> +{
> +	uint32_t *walker = ibb->ptr;
> +	unsigned int tail_lanes = work_items % SIMD_WIDTH;
> +
> +	/* The NEO kernel binary has its own EOT; only the walker/batch is emitted. */
> +	xehp_emit_compute_walk(ibb, 0, 0, work_items, 1, idd, 0);
> +
> +	/* COMPUTE_WALKER_BODY dword numbering is offset by the command header:
> +	 * DW1 is the reserved debug object, DW2/3 carry the indirect payload,
> +	 * DW4 has SIMD/inline controls, and DW5 is the execution mask.
> +	 */
> +	walker[1] = 0; /* Debug object. */
> +	walker[2] = indirect_bytes;
> +	walker[3] = indirect_offset;
> +	walker[4] = 1u << 25; /* Emit the 32-byte cross-thread inline prefix. */
> +	walker[5] = tail_lanes ? (1u << tail_lanes) - 1 : 0xff;
> +	walker[6] = 0; /* No hardware local-ID maxima: IDs are in indirect data. */
> +	walker[7] = group_count;
> +	walker[8] = 1;
> +	walker[9] = 1;
> +	walker[10] = 0;
> +	walker[11] = 0;
> +	walker[12] = 0;
> +
> +	memcpy(&walker[31], data, CTS_INLINE_BYTES);
> +}
> +
> +static void build_dispatch(struct intel_bb *ibb, struct intel_buf *src,
> +			   struct intel_buf *dst,
> +			   const struct gpgpu_shader *shader)
> +{
> +	const uint32_t group_count = GROUP_COUNT;
> +	const uint32_t work_items = WORK_ITEMS_PER_GROUP;
> +	struct xehp_interface_descriptor_data idd;
> +	struct neo_cross_thread cross_thread;
> +	uint8_t *map;
> +	uint32_t indirect_offset;
> +	uint32_t *binding_table;
> +	uint32_t input_surface, output_surface;
> +	uint32_t thread_count = (work_items + SIMD_WIDTH - 1) / SIMD_WIDTH;
> +	uint32_t local_id_bytes = thread_count * CTS_LOCAL_ID_BYTES_PER_THREAD;
> +	uint32_t indirect_bytes = CTS_CROSS_THREAD_BYTES - CTS_INLINE_BYTES +
> +				   local_id_bytes;
> +	uint32_t indirect_storage_bytes = (indirect_bytes + 63) & ~63u;
> +
> +	intel_bb_add_intel_buf(ibb, src, false);
> +	intel_bb_add_intel_buf(ibb, dst, true);
> +	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
> +
> +	/* The helper takes 16-byte instruction slots but only copies the kernel
> +	 * bytes. Replace its one surface with NEO's two bindful BTIs (src, dst).
> +	 */
> +	xehp_fill_interface_descriptor(ibb, dst, shader, &idd);
> +	binding_table = intel_bb_ptr_get(ibb,
> +					 idd.desc4.binding_table_pointer << 5);
> +	input_surface = add_raw_buffer_surface(ibb, src, INPUT_BYTES, false);
> +	output_surface = add_raw_buffer_surface(ibb, dst, INPUT_BYTES, true);
> +	binding_table[0] = input_surface;
> +	binding_table[1] = output_surface;
> +	configure_neo_idd(&idd, thread_count);
> +	fill_cross_thread_data(&cross_thread, src, dst);
> +
> +	/* The walker inlines bytes 0..31; indirect data begins with bytes
> +	 * 32..95, followed by SIMD8 local ID records.
> +	 */
> +	intel_bb_ptr_align(ibb, 64);
> +	indirect_offset = intel_bb_offset(ibb);
> +	map = intel_bb_ptr(ibb);
> +	intel_bb_ptr_add(ibb, indirect_storage_bytes);
> +	memset(map, 0, indirect_storage_bytes);
> +	memcpy(map, (uint8_t *)&cross_thread + CTS_INLINE_BYTES,
> +	       CTS_CROSS_THREAD_BYTES - CTS_INLINE_BYTES);
> +	populate_neo_local_ids(map + CTS_CROSS_THREAD_BYTES - CTS_INLINE_BYTES,
> +			       thread_count, work_items);
> +
> +	intel_bb_ptr_set(ibb, 0);
> +	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
> +		     PIPELINE_SELECT_GPGPU);
> +	emit_sba_with_indirect_base(ibb);
> +	emit_neo_compute_mode_state(ibb);
> +	xehp_emit_state_binding_table_pool_alloc(ibb);
> +	/* NEO CFE preamble: 1024 threads, one walker, normal overdispatch. */
> +	emit_neo_cfe_state(ibb);
> +	emit_neo_cts_walker(ibb, &idd, indirect_offset, indirect_bytes,
> +			    group_count, work_items, &cross_thread);
> +	/* Match the post-walker DC flush used by IGT's Gen12 compute batch. */
> +	intel_bb_out(ibb, 0x7a000004); /* Gen125 PIPE_CONTROL, 6 dwords. */
> +	intel_bb_out(ibb, 0x00100120); /* CS stall + DC flush + notify. */
> +	intel_bb_out(ibb, 0);
> +	intel_bb_out(ibb, 0);
> +	intel_bb_out(ibb, 0);
> +	intel_bb_out(ibb, 0);
> +	intel_bb_out(ibb, MI_BATCH_BUFFER_END);
> +	intel_bb_ptr_align(ibb, 32);
> +	igt_assert_lte(intel_bb_offset(ibb), BATCH_STATE_SPLIT);
> +
> +	igt_info("native NEO CTS: CCS, original kernel, %u groups x %u items, "
> +		 "%u threads/group, "
> +		 "%u-byte SLM, %u-byte indirect payload, %u submissions\n",
> +		 group_count, work_items, thread_count,
> +		 (unsigned int)GROUP_BYTES,
> +		 indirect_bytes, DISPATCH_COUNT);
> +}
> +
> +static void run_neo_cts_copy(void)
> +{
> +	struct intel_buf src = {}, dst = {};
> +	struct gpgpu_shader *neo_shader;
> +	struct i915_engine_class_instance *engines;
> +	const intel_ctx_t *ctx;
> +	struct buf_ops *bops;
> +	struct intel_bb *ibb;
> +	struct drm_i915_reset_stats reset_stats;
> +	unsigned int engine_count;
> +	int fd;
> +
> +	fd = drm_open_driver_render(DRIVER_INTEL);
> +	igt_require_gem(fd);
> +	igt_require(IS_DG2(intel_get_drm_devid(fd)));
> +	if (getenv("IGT_ASYNC_STRIDED_COPY_KEEP_WA"))
> +		igt_info("Wa_22013059131 ownership: kernel (default)\n");
> +	else
> +		opt_out_of_wa_22013059131(fd);
> +	igt_require_f(gem_get_lmem_region_count(fd) > 0,
> +		      "DG2 local-memory region is required for CTS buffer placement\n");
> +	neo_shader = gem_async_strided_copy_shader_create(fd);
> +	igt_assert_eq(neo_shader->size * sizeof(*neo_shader->code), 3072);
> +	engines = gem_list_engines(fd, 1, 1u << I915_ENGINE_CLASS_COMPUTE,
> +				   &engine_count);
> +	igt_require_f(engines && engine_count,
> +		      "DG2 compute engine (CCS) is required for this kernel\n");
> +	ctx = intel_ctx_create_for_engine(fd, I915_ENGINE_CLASS_COMPUTE,
> +					  engines[0].engine_instance);
> +	free(engines);
> +	bops = buf_ops_create(fd);
> +
> +	/* Preserve NEO's device-local placement for the reproducer. */
> +	intel_buf_init_in_region(bops, &src, INPUT_BYTES / 4, 1, 32, 0,
> +				 I915_TILING_NONE, 0, REGION_LMEM(0));
> +	intel_buf_init_in_region(bops, &dst, INPUT_BYTES / 4, 1, 32, 0,
> +				 I915_TILING_NONE, 0, REGION_LMEM(0));
> +	igt_assert_eq(src.surface[0].size, INPUT_BYTES);
> +	igt_assert_eq(dst.surface[0].size, INPUT_BYTES);
> +	init_buffer(&src, false);
> +	init_buffer(&dst, true);
> +
> +	ibb = intel_bb_create_with_context(fd, ctx->id, 0, &ctx->cfg, 16 * PAGE_SIZE);
> +	build_dispatch(ibb, &src, &dst, neo_shader);
> +	gpgpu_shader_destroy(neo_shader);
> +	if (getenv("IGT_DUMP_BB"))
> +		intel_bb_dump(ibb, getenv("IGT_DUMP_BB"), true);
> +	get_reset_stats(fd, ctx->id, &reset_stats);
> +	for (unsigned int i = 0; i < DISPATCH_COUNT; i++)
> +		intel_bb_exec(ibb, intel_bb_offset(ibb),
> +			      I915_EXEC_DEFAULT | I915_EXEC_NO_RELOC, true);
> +	intel_bb_destroy(ibb);
> +
> +	check_output(&dst);
> +	check_for_gpu_reset(fd, ctx->id, &reset_stats);
> +
> +	intel_buf_close(bops, &src);
> +	intel_buf_close(bops, &dst);
> +	buf_ops_destroy(bops);
> +	intel_ctx_destroy(fd, ctx);
> +	close(fd);
> +}
> +
> +int igt_main()
> +{
> +	igt_describe("Submit the native NEO int16 stride-one copy workload and "
> +		     "validate its output.");
> +	igt_subtest("int16-stride1")
> +		run_neo_cts_copy();
> +}
> diff --git a/tests/intel/gem_async_strided_copy_shader.c b/tests/intel/gem_async_strided_copy_shader.c
> new file mode 100644
> index 000000000..06976a2f1
> --- /dev/null
> +++ b/tests/intel/gem_async_strided_copy_shader.c
> @@ -0,0 +1,473 @@
> +// SPDX-License-Identifier: MIT OR Apache-2.0
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <string.h>
> +
> +#include "gpgpu_shader.h"
> +#include "igt.h"
> +
> +struct gpgpu_shader *gem_async_strided_copy_shader_create(int fd);
> +
> +struct gpgpu_shader *gem_async_strided_copy_shader_create(int fd)
> +{
> +	struct gpgpu_shader *shader = gpgpu_shader_create(fd);
> +
> +	igt_require_f(shader->gfx_ver == 1250 || shader->gfx_ver == 1255,
> +		      "CTS kernel assembly is for XeHPG/DG2 (gfx_ver 1250/1255), got %u\n",
> +		      shader->gfx_ver);
> +
> +	emit_iga64_code(shader, gem_async_strided_copy_neo_cts_l2g_int16, R"(
> +L0:
> +/* [0000]  00000000`00000000`7F054220`80030061 */
> +(W) mov (8|M0) r127.0<1>:ud 0x0:ud
> +/* [0010]  FFFFFFC0`02000004`7F458220`80000065 */
> +(W) and (1|M0) r127.2<1>:ud r0.0<0;1,0>:ud 0xFFFFFFC0:ud
> +/* [0020]  00FF00FF`01000044`7F058110`80000065 */
> +(W) and (1|M0) r127.0<1>:uw r0.4<0;1,0>:uw 0xFF:uw
> +/* [0030]  00000040`02007F44`7F458220`80001A40 */
> +(W) add (1|M0) r127.2<1>:ud r127.2<0;1,0>:ud 0x40:ud {I@2}
> +/* [0040]  00000000`02007F44`7F458220`80001940 */
> +(W) add (1|M0) r127.2<1>:ud r127.2<0;1,0>:ud 0x0:ud {I@1}
> +/* [0050]  00607F04`01017F44`7F448220`8000195B */
> +(W) mad (1|M0) r127.2<1>:ud r127.2<0;0>:ud r127.0<0;0>:uw 0x60:uw {I@1}
> +/* [0060]  00000000`00100104`04050220`80030061 */
> +(W) mov (8|M0) r4.0<1>:ud r1.0<1;1,0>:ud
> +/* [0070]  02100000`A7FA7F0C`01140000`80039031  wr:1h+0, rd:2; oword aligned block read x4 */
> +(W) send.dc0 (8|M0) r1 r127 null:0 0x0 0x022843FD {A@1,$0}
> +/* [0080]  00400040`01007F44`7F458220`80003040 */
> +(W) add (1|M0) r127.2<1>:ud r127.2<0;1,0>:ud 0x40:uw {$0.src}
> +/* [0090]  02100000`A5FA7F0C`030C0000`80039131  wr:1h+0, rd:1; oword aligned block read x2 */
> +(W) send.dc0 (8|M0) r3 r127 null:0 0x0 0x021842FD {A@1,$1}
> +/* [00A0]  00000000`00000000`00000000`00000060 */
> +nop
> +/* [00B0]  00000000`00000000`00000000`00000060 */
> +nop
> +/* [00C0]  00000000`00000000`7F054220`80033161 */
> +(W) mov (8|M0) r127.0<1>:ud 0x0:ud {$1.src}
> +/* [00D0]  FFFFFFC0`02000004`7F458220`80000065 */
> +(W) and (1|M0) r127.2<1>:ud r0.0<0;1,0>:ud 0xFFFFFFC0:ud
> +/* [00E0]  00000000`02007F44`7F458220`80001940 */
> +(W) add (1|M0) r127.2<1>:ud r127.2<0;1,0>:ud 0x0:ud {I@1}
> +/* [00F0]  02100000`A7FA7F0C`05140000`80039231  wr:1h+0, rd:2; oword aligned block read x4 */
> +(W) send.dc0 (8|M0) r5 r127 null:0 0x0 0x022843FD {A@1,$2}
> +/* [0100]  00000000`00100004`1C050220`80030061 */
> +(W) mov (8|M0) r28.0<1>:ud r0.0<1;1,0>:ud
> +/* [0110]  04C004C0`01008000`80018220`80000966 */
> +(W) or (1|M0) cr0.0<1>:ud cr0.0<0;1,0>:ud 0x4C0:uw {A@1}
> +/* [0120]                    00110001`E8000901 */
> +sync.nop null {Compacted,A@1}
> +/* [0128]                    00110001`E8002201 */
> +sync.nop null {Compacted,$2.dst}
> +/* [0130]  00000000`350005A4`00018660`80830970 */
> +(W) cmp (8|M0) (gt)f1.0 null<1>:d r5.5<0;1,0>:d 0:w {A@1}
> +/* [0140]  000001A8`000001A8`0000C000`1183002E */
> +(~f1.0) goto (8|M0) L744 L744
> +L336:
> +/* [0150]  00100104`010005A4`1D050660`00032041 */
> +mul (8|M0) r29.0<1>:d r5.5<0;1,0>:d r1.0<1;1,0>:uw {$0.dst}
> +/* [0160]  00000000`00000000`06854560`80000061 */
> +(W) mov (1|M0) r6.4<1>:d 0:w
> +L368:
> +/* [0170]  00000684`06101D04`20010660`00031940 */
> +add (8|M0) acc0.0<1>:d r29.0<1;1,0>:d r6.4<0;1,0>:d {I@1}
> +/* [0180]  00010001`05000684`06858660`80000040 */
> +(W) add (1|M0) r6.4<1>:d r6.4<0;1,0>:d 1:w
> +/* [0190]  00000000`00000000`08054560`80030061 */
> +(W) mov (8|M0) r8.0<1>:d 0:w
> +/* [01A0]  00060006`05102000`07058660`00033369 */
> +shl (8|M0) r7.0<1>:d acc0.0<1;1,0>:d 6:w {$3.src}
> +/* [01B0]  000005A4`56000684`00010660`80C31B70 */
> +(W) cmp (8|M0) (lt)f1.1 null<1>:d r6.4<0;1,0>:d r5.5<0;1,0>:d {I@3}
> +/* [01C0]                    00110800`61091B61 */
> +mov (8|M0) r9.0<1>:f r8.0<0;1,0>:f {Compacted,I@3}
> +/* [01C8]  00000000`00000824`0A050660`00030061 */
> +mov (8|M0) r10.0<1>:d r8.1<0;1,0>:d
> +/* [01D8]  00000000`00000844`0B050660`00030061 */
> +mov (8|M0) r11.0<1>:d r8.2<0;1,0>:d
> +/* [01E8]  00000000`00000864`0C050660`00030061 */
> +mov (8|M0) r12.0<1>:d r8.3<0;1,0>:d
> +/* [01F8]  00000000`00000884`0D050660`00030061 */
> +mov (8|M0) r13.0<1>:d r8.4<0;1,0>:d
> +/* [0208]  00000000`000008A4`0E050660`00030061 */
> +mov (8|M0) r14.0<1>:d r8.5<0;1,0>:d
> +/* [0218]  00000000`000008C4`0F050660`00030061 */
> +mov (8|M0) r15.0<1>:d r8.6<0;1,0>:d
> +/* [0228]  00000000`000008E4`10050660`00030061 */
> +mov (8|M0) r16.0<1>:d r8.7<0;1,0>:d
> +/* [0238]                    00110800`61123461 */
> +mov (8|M0) r18.0<1>:f r8.0<0;1,0>:f {Compacted,$4.src}
> +/* [0240]  00000000`00000824`13050660`00030061 */
> +mov (8|M0) r19.0<1>:d r8.1<0;1,0>:d
> +/* [0250]  00000000`00000844`14050660`00030061 */
> +mov (8|M0) r20.0<1>:d r8.2<0;1,0>:d
> +/* [0260]  00000000`00000864`15050660`00030061 */
> +mov (8|M0) r21.0<1>:d r8.3<0;1,0>:d
> +/* [0270]  00000000`00000884`16050660`00030061 */
> +mov (8|M0) r22.0<1>:d r8.4<0;1,0>:d
> +/* [0280]  00000000`000008A4`17050660`00030061 */
> +mov (8|M0) r23.0<1>:d r8.5<0;1,0>:d
> +/* [0290]  00000000`000008C4`18050660`00030061 */
> +mov (8|M0) r24.0<1>:d r8.6<0;1,0>:d
> +/* [02A0]  00000000`000008E4`19050660`00030061 */
> +mov (8|M0) r25.0<1>:d r8.7<0;1,0>:d
> +/* [02B0]                    02000702`61110040 */
> +add (8|M0) r17.0<1>:d r7.0<1;1,0>:d 32:w {Compacted}
> +/* [02B8]  03900944`EA08070C`00000000`0003A331  wr:1+8, rd:0; store.slm.d32x8.a32 */
> +send.slm (8|M0) null r7 r9:8 0x0 0x020E4504 {A@2,$3}
> +/* [02C8]  03901244`EA08110C`00000000`00039431  wr:1+8, rd:0; store.slm.d32x8.a32 */
> +send.slm (8|M0) null r17 r18:8 0x0 0x020E4504 {A@1,$4}
> +/* [02D8]  00000010`FFFFFE98`0000C002`01C3002E */
> +(f1.1) goto.b (8|M0) L744 L368
> +L744:
> +/* [02E8]  00000010`00000000`00004000`0003002F */
> +join (8|M0) L760
> +L760:
> +/* [02F8]                    00110001`E8003301 */
> +sync.nop null {Compacted,$3.src}
> +/* [0300]  00000000`E03E1C0C`070C0000`80004531  wr:1+0, rd:1; fence.slm.none.group */
> +(W) send.slm (1|M0) r7 r28 null:0 0x0 0x0210001F {$5}
> +/* [0310]                    00010038`A2080061 */
> +(W) mov (1|M0) r8.2<1>:f 0.0:f {Compacted}
> +/* [0318]  00000000`00001C5C`08550000`80011161 */
> +(W) mov (2|M0) r8.10<1>:ub r28.11<0;1,0>:ub {F@1}
> +/* [0328]  00000000`00100704`00010220`80032561 */
> +(W) mov (8|M0) null<1>:ud r7.0<1;1,0>:ud {$5.dst}
> +/* [0338]  00000000`3008080C`00000000`8000A631  wr:1+0, rd:0; signal barrier */
> +(W) send.gtwy (1|M0) null r8 null:0 0x0 0x02000004 {A@2,$6}
> +/* [0348]  00000000`E0000000`00010000`80000001 */
> +(W) sync.bar null
> +/* [0358]  00000158`00000158`0000C000`1183002E */
> +(~f1.0) goto (8|M0) L1200 L1200
> +L872:
> +/* [0368]  00001C24`01000464`20010660`80000041 */
> +(W) mul (1|M0) acc0.0<1>:d r4.3<0;1,0>:d r28.2<0;1,0>:uw
> +/* [0378]  00001C24`06000464`05050660`80000049 */
> +(W) mach (1|M0) r5.0<1>:d r4.3<0;1,0>:d r28.1<0;1,0>:d
> +/* [0388]  00100104`010005A4`1F050660`00032041 */
> +mul (8|M0) r31.0<1>:d r5.5<0;1,0>:d r1.0<1;1,0>:uw {$0.dst}
> +/* [0398]  04040104`010E0504`07040660`00031A52 */
> +add3 (8|M0) r7.0<1>:d r5.0<0;0>:d r1.0<1;0>:uw r4.0<0>:d {I@2}
> +/* [03A8]  00000000`00000000`06A54560`80000061 */
> +(W) mov (1|M0) r6.5<1>:d 0:w
> +/* [03B8]                    05100736`24201A41 */
> +(W) mul (8|M0) acc0.0<1>:d r7.0<1;1,0>:d r5.10<0;1,0>:uw {Compacted,I@2}
> +/* [03C0]                    05100732`A11E0049 */
> +mach (8|M0) r30.0<1>:d r7.0<1;1,0>:d r5.5<0;1,0>:d {Compacted}
> +L968:
> +/* [03C8]                    06101E32`A1071940 */
> +add (8|M0) r7.0<1>:d r30.0<1;1,0>:d r6.5<0;1,0>:d {Compacted,I@1}
> +/* [03D0]                    06101F32`A11A3740 */
> +add (8|M0) r26.0<1>:d r31.0<1;1,0>:d r6.5<0;1,0>:d {Compacted,$7.src}
> +/* [03D8]                    0510074E`24201A41 */
> +(W) mul (8|M0) acc0.0<1>:d r7.0<1;1,0>:d r5.12<0;1,0>:uw {Compacted,I@2}
> +/* [03E0]                    0510074A`A1070049 */
> +mach (8|M0) r7.0<1>:d r7.0<1;1,0>:d r5.6<0;1,0>:d {Compacted}
> +/* [03E8]  00010001`050006A4`06A58660`80000040 */
> +(W) add (1|M0) r6.5<1>:d r6.5<0;1,0>:d 1:w
> +/* [03F8]                    00600702`61071A69 */
> +shl (8|M0) r7.0<1>:d r7.0<1;1,0>:d 6:w {Compacted,I@2}
> +/* [0400]                    00601A02`611A0069 */
> +shl (8|M0) r26.0<1>:d r26.0<1;1,0>:d 6:w {Compacted}
> +/* [0408]                    00110001`E8003601 */
> +sync.nop null {Compacted,$6.src}
> +/* [0410]                    05100752`A1081A40 */
> +add (8|M0) r8.0<1>:d r7.0<1;1,0>:d r5.7<0;1,0>:d {Compacted,I@2}
> +/* [0418]  002005E4`06050704`09048668`00030052 */
> +add3 (8|M0) r9.0<1>:d r7.0<1;0>:d r5.7<0;0>:d 32:w
> +/* [0428]                    00110001`E8003401 */
> +sync.nop null {Compacted,$4.src}
> +/* [0430]  06100000`FA00088C`0A440000`0003A931  wr:1+0, rd:8; load.ugm.d32x8.a32.ca.ca.bti[0] */
> +send.ugm (8|M0) r10 r8 null:0 0x0 0x62884500 {A@2,$9}
> +/* [0440]                    00110001`E8003801 */
> +sync.nop null {Compacted,$8.src}
> +/* [0448]  06100000`FA00098C`12440000`00039A31  wr:1+0, rd:8; load.ugm.d32x8.a32.ca.ca.bti[0] */
> +send.ugm (8|M0) r18 r9 null:0 0x0 0x62884500 {A@1,$10}
> +/* [0458]  000005A4`560006A4`00010660`80830070 */
> +(W) cmp (8|M0) (lt)f1.0 null<1>:d r6.5<0;1,0>:d r5.5<0;1,0>:d
> +/* [0468]                    02001A02`611B0040 */
> +add (8|M0) r27.0<1>:d r26.0<1;1,0>:d 32:w {Compacted}
> +/* [0470]                    00110001`E8002901 */
> +sync.nop null {Compacted,$9.dst}
> +/* [0478]  03900A44`EA081A0C`00000000`00034731  wr:1+8, rd:0; store.slm.d32x8.a32 */
> +send.slm (8|M0) null r26 r10:8 0x0 0x020E4504 {$7}
> +/* [0488]                    00110001`E8002A01 */
> +sync.nop null {Compacted,$10.dst}
> +/* [0490]  03901244`EA081B0C`00000000`00039831  wr:1+8, rd:0; store.slm.d32x8.a32 */
> +send.slm (8|M0) null r27 r18:8 0x0 0x020E4504 {A@1,$8}
> +/* [04A0]  00000010`FFFFFF28`0000C002`0183002E */
> +(f1.0) goto.b (8|M0) L1200 L968
> +L1200:
> +/* [04B0]  00000010`00000000`00004000`0003002F */
> +join (8|M0) L1216
> +L1216:
> +/* [04C0]  00000000`E03E1C0C`070C0000`80004B31  wr:1+0, rd:1; fence.slm.none.group */
> +(W) send.slm (1|M0) r7 r28 null:0 0x0 0x0210001F {$11}
> +/* [04D0]                    00010038`A2083661 */
> +(W) mov (1|M0) r8.2<1>:f 0.0:f {Compacted,$6.src}
> +/* [04D8]  00000000`00001C5C`08550000`80011161 */
> +(W) mov (2|M0) r8.10<1>:ub r28.11<0;1,0>:ub {F@1}
> +/* [04E8]  00000000`00100704`00010220`80032B61 */
> +(W) mov (8|M0) null<1>:ud r7.0<1;1,0>:ud {$11.dst}
> +/* [04F8]  00000000`3008080C`00000000`8000AC31  wr:1+0, rd:0; signal barrier */
> +(W) send.gtwy (1|M0) null r8 null:0 0x0 0x02000004 {A@2,$12}
> +/* [0508]  00000000`E0000000`00010000`80000001 */
> +(W) sync.bar null
> +/* [0518]  000005C4`01000584`20010660`80000041 */
> +(W) mul (1|M0) acc0.0<1>:d r5.4<0;1,0>:d r5.12<0;1,0>:uw
> +/* [0528]  00100304`01000644`09050660`00032141 */
> +mul (8|M0) r9.0<1>:d r6.2<0;1,0>:d r3.0<1;1,0>:uw {$1.dst}
> +/* [0538]  000005C4`06000584`0A050660`80003749 */
> +(W) mach (1|M0) r10.0<1>:d r5.4<0;1,0>:d r5.6<0;1,0>:d {$7.src}
> +/* [0548]                    00110001`E8002001 */
> +sync.nop null {Compacted,$0.dst}
> +/* [0550]  00100204`01100904`09050660`00031A40 */
> +add (8|M0) r9.0<1>:d r9.0<1;1,0>:d r2.0<1;1,0>:uw {I@2}
> +/* [0560]  00000A04`01001C24`20010220`80001A41 */
> +(W) mul (1|M0) acc0.0<1>:ud r28.1<0;1,0>:ud r10.0<0;1,0>:uw {I@2}
> +/* [0570]                    0A111C23`220B0049 */
> +(W) mach (1|M0) r11.0<1>:ud r28.1<0;1,0>:ud r10.0<0;1,0>:ud {Compacted}
> +/* [0578]                    09610626`24201B41 */
> +(W) mul (8|M0) acc0.0<1>:d r6.1<0;1,0>:d r9.0<2;1,0>:uw {Compacted,I@3}
> +/* [0580]  00000000`150005C4`00018660`80C30070 */
> +(W) cmp (8|M0) (eq)f1.1 null<1>:d r5.6<0;1,0>:d 0:w
> +/* [0590]                    09010622`A1090049 */
> +mach (8|M0) r9.0<1>:d r6.1<0;1,0>:d r9.0<1;1,0>:d {Compacted}
> +/* [0598]  00000624`01000644`20010660`80000041 */
> +(W) mul (1|M0) acc0.0<1>:d r6.2<0;1,0>:d r6.2<0;1,0>:uw
> +/* [05A8]  00000624`06000644`0C050660`80000049 */
> +(W) mach (1|M0) r12.0<1>:d r6.2<0;1,0>:d r6.1<0;1,0>:d
> +/* [05B8]                    00610BA2`62061E69 */
> +(W) shl (1|M0) r6.6<1>:d r11.0<0;1,0>:d 6:w {Compacted,I@6}
> +/* [05C0]                    06110C1E`22201A41 */
> +(W) mul (1|M0) acc0.0<1>:d r12.0<0;1,0>:d r6.6<0;1,0>:uw {Compacted,I@2}
> +/* [05C8]  01F1055A`6220006C */
> +(W) asr (1|M0) r32.0<1>:d r5.4<0;1,0>:d 31:w {Compacted}
> +/* [05D0]                    01F10A02`620D006C */
> +(W) asr (1|M0) r13.0<1>:d r10.0<0;1,0>:d 31:w {Compacted}
> +/* [05D8]  00100104`01100904`21050660`00030040 */
> +add (8|M0) r33.0<1>:d r9.0<1;1,0>:d r1.0<1;1,0>:uw
> +/* [05E8]  00000604`060006C4`06E50660`80001D40 */
> +(W) add (1|M0) r6.7<1>:d r6.6<0;1,0>:d r6.0<0;1,0>:d {I@5}
> +/* [05F8]                    06110C1A`A2220049 */
> +(W) mach (1|M0) r34.0<1>:d r12.0<0;1,0>:d r6.3<0;1,0>:d {Compacted}
> +/* [0600]  00000278`00000278`0000C000`01C3002E */
> +(f1.1) goto (8|M0) L2168 L2168
> +L1552:
> +/* [0610]  00000584`52102104`00010220`00431C70 */
> +cmp (8|M0) (lt)f0.1 null<1>:ud r33.0<1;1,0>:ud r5.4<0;1,0>:ud {I@4}
> +/* [0620]  00000000`00000000`0A054990`80000061 */
> +(W) mov (1|M0) r10.0<1>:hf 0.0:hf
> +/* [0630]  00002204`010005C4`20010220`80001B41 */
> +(W) mul (1|M0) acc0.0<1>:ud r5.6<0;1,0>:ud r34.0<0;1,0>:uw {I@3}
> +/* [0640]  00000000`00000000`0B054990`80000061 */
> +(W) mov (1|M0) r11.0<1>:hf 0.0:hf
> +/* [0650]  00002004`16000A04`00010560`01431270 */
> +(f0.1) cmp (8|M0) (eq)f0.1 null<1>:d r10.0<0;1,0>:w r32.0<0;1,0>:d {F@2}
> +/* [0660]  001F001F`050005C4`20258660`8000006C */
> +(W) asr (1|M0) r32.1<1>:d r5.6<0;1,0>:d 31:w
> +/* [0670]  00002204`020005C4`08050222`80003C49 */
> +(W) mach (1|M0) r8.0<1>:ud r5.6<0;1,0>:ud r34.0<0;1,0>:ud {AccWrEn,$12.src}
> +/* [0680]  00002004`52000B04`00010120`11431170 */
> +(~f0.1) cmp (8|M0) (lt)f0.1 null<1>:ud r11.0<0;1,0>:uw r32.0<0;1,0>:ud {F@1}
> +/* [0690]                    00112004`E2070061 */
> +(W) mov (1|M0) r7.0<1>:ud acc0.0<0;1,0>:ud {Compacted}
> +/* [0698]  00002024`01002204`20010260`80001C41 */
> +(W) mul (1|M0) acc0.0<1>:d r34.0<0;1,0>:ud r32.2<0;1,0>:uw {I@4}
> +/* [06A8]  00002024`06002204`09050260`80000049 */
> +(W) mach (1|M0) r9.0<1>:d r34.0<0;1,0>:ud r32.1<0;1,0>:d
> +/* [06B8]  00000000`00000704`20450220`80001B61 */
> +(W) mov (1|M0) r32.2<1>:ud r7.0<0;1,0>:ud {I@3}
> +/* [06C8]                    0911089A`A2201A40 */
> +(W) add (1|M0) r32.3<1>:d r8.0<0;1,0>:d r9.0<0;1,0>:d {Compacted,I@2}
> +/* [06D0]  000001A8`00000350`0000C000`1143002E */
> +(~f0.1) goto (8|M0) L2168 L2592
> +L1760:
> +/* [06E0]  00202104`010005C4`20010220`00030041 */
> +mul (8|M0) acc0.0<1>:ud r5.6<0;1,0>:ud r33.0<2;1,0>:uw
> +/* [06F0]                    2101056B`3E080049 */
> +mach (8|M0) r8.0<1>:ud r5.6<0;1,0>:ud r33.0<1;1,0>:ud {AccWrEn,Compacted}
> +/* [06F8]  00000000`00000000`25054560`00030061 */
> +mov (8|M0) r37.0<1>:d 0:w
> +/* [0708]                    00102004`E1070061 */
> +mov (8|M0) r7.0<1>:ud acc0.0<1;1,0>:ud {Compacted}
> +/* [0710]  00002024`01102104`20010260`80030041 */
> +(W) mul (8|M0) acc0.0<1>:d r33.0<1;1,0>:ud r32.2<0;1,0>:uw
> +/* [0720]  00002024`06102104`09050260`00030049 */
> +mach (8|M0) r9.0<1>:d r33.0<1;1,0>:ud r32.1<0;1,0>:d
> +/* [0730]                    00100700`61231B61 */
> +mov (8|M0) r35.0<1>:f r7.0<1;1,0>:f {Compacted,I@3}
> +/* [0738]                    09000802`A1241940 */
> +add (8|M0) r36.0<1>:d r8.0<1;1,0>:d r9.0<1;1,0>:d {Compacted,I@1}
> +L1856:
> +/* [0740]                    2010232B`3E26114E */
> +addc (8|M0) r38.0<1>:ud r35.0<1;1,0>:ud r32.2<0;1,0>:ud {AccWrEn,Compacted,F@1}
> +/* [0748]                    00602102`61070069 */
> +shl (8|M0) r7.0<1>:d r33.0<1;1,0>:d 6:w {Compacted}
> +/* [0750]  20642404`020A2000`24040228`00031B52 */
> +add3 (8|M0) r36.0<1>:ud acc0.0<1;0>:ud r36.0<1;0>:ud r32.3<0>:ud {I@3}
> +/* [0760]                    22102103`3E27004E */
> +addc (8|M0) r39.0<1>:ud r33.0<1;1,0>:ud r34.0<0;1,0>:ud {AccWrEn,Compacted}
> +/* [0768]                    02000702`61081B40 */
> +add (8|M0) r8.0<1>:d r7.0<1;1,0>:d 32:w {Compacted,I@3}
> +/* [0770]  00000584`52102704`00010220`00431A70 */
> +cmp (8|M0) (lt)f0.1 null<1>:ud r39.0<1;1,0>:ud r5.4<0;1,0>:ud {I@2}
> +/* [0780]  00102504`02102000`25050220`00030040 */
> +add (8|M0) r37.0<1>:ud acc0.0<1;1,0>:ud r37.0<1;1,0>:ud
> +/* [0790]                    00110001`E8003D01 */
> +sync.nop null {Compacted,$13.src}
> +/* [0798]  02100000`EA00070C`09440000`00034F31  wr:1+0, rd:8; load.slm.d32x8.a32 */
> +send.slm (8|M0) r9 r7 null:0 0x0 0x02884500 {$15}
> +/* [07A8]                    00110001`E8003E01 */
> +sync.nop null {Compacted,$14.src}
> +/* [07B0]  02100000`EA00080C`11440000`0003B031  wr:1+0, rd:8; load.slm.d32x8.a32 */
> +send.slm (8|M0) r17 r8 null:0 0x0 0x02884500 {A@3,$0}
> +/* [07C0]  00002004`16102504`00010660`01431970 */
> +(f0.1) cmp (8|M0) (eq)f0.1 null<1>:d r37.0<1;1,0>:d r32.0<0;1,0>:d {I@1}
> +/* [07D0]                    00110001`E8003801 */
> +sync.nop null {Compacted,$8.src}
> +/* [07D8]                    00602302`61193469 */
> +shl (8|M0) r25.0<1>:d r35.0<1;1,0>:d 6:w {Compacted,$4.src}
> +/* [07E0]  19050604`060606C4`1A040660`00031952 */
> +add3 (8|M0) r26.0<1>:d r6.6<0;0>:d r6.0<0;0>:d r25.0<1>:d {I@1}
> +/* [07F0]  00002004`52102504`00010220`11430070 */
> +(~f0.1) cmp (8|M0) (lt)f0.1 null<1>:ud r37.0<1;1,0>:ud r32.0<0;1,0>:ud
> +/* [0800]  00201904`060D06E4`1B048660`00030052 */
> +add3 (8|M0) r27.0<1>:d r6.7<0;0>:d r25.0<1;0>:d 32:w
> +/* [0810]                    00110001`E8002F01 */
> +sync.nop null {Compacted,$15.dst}
> +/* [0818]  07900944`FA081A8D`00000000`0003BD31  wr:1+8, rd:0; store.ugm.d32x8.a32.wb.wb.bti[1] */
> +send.ugm (8|M0) null r26 r9:8 0x1000000 0x620E4504 {A@3,$13}
> +/* [0828]                    00110001`E8002001 */
> +sync.nop null {Compacted,$0.dst}
> +/* [0830]  07901144`FA081B8D`00000000`00039E31  wr:1+8, rd:0; store.ugm.d32x8.a32.wb.wb.bti[1] */
> +send.ugm (8|M0) null r27 r17:8 0x1000000 0x620E4504 {A@1,$14}
> +/* [0840]  00000038`000001E0`0000C000`1143002E */
> +(~f0.1) goto (8|M0) L2168 L2592
> +L2128:
> +/* [0850]                    00102600`61230061 */
> +mov (8|M0) r35.0<1>:f r38.0<1;1,0>:f {Compacted}
> +/* [0858]  00000000`00102704`21050660`00030061 */
> +mov (8|M0) r33.0<1>:d r39.0<1;1,0>:d
> +/* [0868]  FFFFFED8`00000000`00004000`80000020 */
> +(W) jmpi L1856
> +L2168:
> +/* [0878]  000001A8`00000000`00004000`0003002F */
> +join (8|M0) L2592
> +L2184:
> +/* [0888]  00000584`52102104`00010220`00031B70 */
> +cmp (8|M0) (lt)f0.0 null<1>:ud r33.0<1;1,0>:ud r5.4<0;1,0>:ud {I@3}
> +/* [0898]  00000000`00000000`04C54990`80000061 */
> +(W) mov (1|M0) r4.12<1>:hf 0.0:hf
> +/* [08A8]  00000000`00000000`05054990`80000061 */
> +(W) mov (1|M0) r5.0<1>:hf 0.0:hf
> +/* [08B8]  00002004`160004C4`00010560`01031270 */
> +(f0.0) cmp (8|M0) (eq)f0.0 null<1>:d r4.12<0;1,0>:w r32.0<0;1,0>:d {F@2}
> +/* [08C8]  00002004`52000504`00010120`11031170 */
> +(~f0.0) cmp (8|M0) (lt)f0.0 null<1>:ud r5.0<0;1,0>:uw r32.0<0;1,0>:ud {F@1}
> +/* [08D8]  00000148`00000148`0000C000`1103002E */
> +(~f0.0) goto (8|M0) L2592 L2592
> +L2280:
> +/* [08E8]  00000000`00000000`28054560`00030061 */
> +mov (8|M0) r40.0<1>:d 0:w
> +L2296:
> +/* [08F8]                    22102103`3E29004E */
> +addc (8|M0) r41.0<1>:ud r33.0<1;1,0>:ud r34.0<0;1,0>:ud {AccWrEn,Compacted}
> +/* [0900]                    00602102`61070069 */
> +shl (8|M0) r7.0<1>:d r33.0<1;1,0>:d 6:w {Compacted}
> +/* [0908]  00000584`52102904`00010220`00031A70 */
> +cmp (8|M0) (lt)f0.0 null<1>:ud r41.0<1;1,0>:ud r5.4<0;1,0>:ud {I@2}
> +/* [0918]  00102804`02102000`28050220`00030040 */
> +add (8|M0) r40.0<1>:ud acc0.0<1;1,0>:ud r40.0<1;1,0>:ud
> +/* [0928]                    00110001`E8003C01 */
> +sync.nop null {Compacted,$12.src}
> +/* [0930]                    02000702`61081B40 */
> +add (8|M0) r8.0<1>:d r7.0<1;1,0>:d 32:w {Compacted,I@3}
> +/* [0938]  00002002`20000000`00014200`00000001 */
> +sync.allrd ($1,$13)
> +/* [0948]  02100000`EA00070C`09440000`00034331  wr:1+0, rd:8; load.slm.d32x8.a32 */
> +send.slm (8|M0) r9 r7 null:0 0x0 0x02884500 {$3}
> +/* [0958]  00002004`16102804`00010660`01031A70 */
> +(f0.0) cmp (8|M0) (eq)f0.0 null<1>:d r40.0<1;1,0>:d r32.0<0;1,0>:d {I@2}
> +/* [0968]  00004004`20000000`00014200`00000001 */
> +sync.allrd ($2,$14)
> +/* [0978]  02100000`EA00080C`11440000`0003A531  wr:1+0, rd:8; load.slm.d32x8.a32 */
> +send.slm (8|M0) r17 r8 null:0 0x0 0x02884500 {A@2,$5}
> +/* [0988]                    00110001`E8003801 */
> +sync.nop null {Compacted,$8.src}
> +/* [0990]  07050604`060606C4`19040660`00033452 */
> +add3 (8|M0) r25.0<1>:d r6.6<0;0>:d r6.0<0;0>:d r7.0<1>:d {$4.src}
> +/* [09A0]  00200704`060D06E4`1A048660`00030052 */
> +add3 (8|M0) r26.0<1>:d r6.7<0;0>:d r7.0<1;0>:d 32:w
> +/* [09B0]  00002004`52102804`00010220`11030070 */
> +(~f0.0) cmp (8|M0) (lt)f0.0 null<1>:ud r40.0<1;1,0>:ud r32.0<0;1,0>:ud
> +/* [09C0]                    00110001`E8002301 */
> +sync.nop null {Compacted,$3.dst}
> +/* [09C8]  07900944`FA08198D`00000000`0003B131  wr:1+8, rd:0; store.ugm.d32x8.a32.wb.wb.bti[1] */
> +send.ugm (8|M0) null r25 r9:8 0x1000000 0x620E4504 {A@3,$1}
> +/* [09D8]                    00110001`E8002501 */
> +sync.nop null {Compacted,$5.dst}
> +/* [09E0]  07901144`FA081A8D`00000000`0003A231  wr:1+8, rd:0; store.ugm.d32x8.a32.wb.wb.bti[1] */
> +send.ugm (8|M0) null r26 r17:8 0x1000000 0x620E4504 {A@2,$2}
> +/* [09F0]  00000030`00000030`0000C000`1103002E */
> +(~f0.0) goto (8|M0) L2592 L2592
> +L2560:
> +/* [0A00]  00000000`00102904`21050660`00030061 */
> +mov (8|M0) r33.0<1>:d r41.0<1;1,0>:d
> +/* [0A10]  FFFFFEE8`00000000`00004000`80000020 */
> +(W) jmpi L2296
> +L2592:
> +/* [0A20]  00000010`00000000`00004000`0003002F */
> +join (8|M0) L2608
> +L2608:
> +/* [0A30]  00040000`F83E1C0C`070C0000`80004631  wr:1+0, rd:1; fence.ugm.evict.tile */
> +(W) send.ugm (1|M0) r7 r28 null:0 0x0 0x0210141F {$6}
> +/* [0A40]                    00010038`A2083C61 */
> +(W) mov (1|M0) r8.2<1>:f 0.0:f {Compacted,$12.src}
> +/* [0A48]  00000000`00001C5C`08550000`80011161 */
> +(W) mov (2|M0) r8.10<1>:ub r28.11<0;1,0>:ub {F@1}
> +/* [0A58]  00000000`00100704`00010220`80032661 */
> +(W) mov (8|M0) null<1>:ud r7.0<1;1,0>:ud {$6.dst}
> +/* [0A68]  00000000`3008080C`00000000`8000A731  wr:1+0, rd:0; signal barrier */
> +(W) send.gtwy (1|M0) null r8 null:0 0x0 0x02000004 {A@2,$7}
> +/* [0A78]  00000000`E0000000`00010000`80000001 */
> +(W) sync.bar null
> +/* [0A88]  00002002`20000000`00014200`00000001 */
> +sync.allrd ($1,$13)
> +/* [0A98]  00000000`E03E1C0C`090C0000`80004931  wr:1+0, rd:1; fence.slm.none.group */
> +(W) send.slm (1|M0) r9 r28 null:0 0x0 0x0210001F {$9}
> +/* [0AA8]                    00010038`A20A0061 */
> +(W) mov (1|M0) r10.2<1>:f 0.0:f {Compacted}
> +/* [0AB0]  00000000`00001C5C`0A550000`80011161 */
> +(W) mov (2|M0) r10.10<1>:ub r28.11<0;1,0>:ub {F@1}
> +/* [0AC0]  00000000`00100904`00010220`80032961 */
> +(W) mov (8|M0) null<1>:ud r9.0<1;1,0>:ud {$9.dst}
> +/* [0AD0]  00000000`30080A0C`00000000`8000AA31  wr:1+0, rd:0; signal barrier */
> +(W) send.gtwy (1|M0) null r10 null:0 0x0 0x02000004 {A@2,$10}
> +/* [0AE0]  00000000`E0000000`00010000`80000001 */
> +(W) sync.bar null
> +/* [0AF0]                    00101C00`647F0061 */
> +(W) mov (8|M0) r127.0<1>:f r28.0<1;1,0>:f {Compacted}
> +/* [0AF8]  00000000`30207F0C`00000004`80000931  wr:1+0, rd:0; end of thread */
> +(W) send.gtwy (1|M0) null r127 null:0 0x0 0x02000010 {EOT,A@1}
> +L2824:
> +/* [0B08]  00000000`00000000`00000000`00000060 */
> +nop
> +/* [0B18]  9CA64D43`00000000`00014220`80040061 */
> +(W) mov (16|M0) null<1>:ud 0x9CA64D43:ud
> +/* [0B28]  6FF697E4`00000000`00014220`80040061 */
> +(W) mov (16|M0) null<1>:ud 0x6FF697E4:ud
> +/* [0B38]  00000000`00000000`00014220`80040061 */
> +(W) mov (16|M0) null<1>:ud 0x0:ud
> +/* [0B48]  00000001`00000000`00014220`80040061 */
> +(W) mov (16|M0) null<1>:ud 0x1:ud
> +)");
> +
> +	igt_assert_eq(shader->size, 726);
> +	igt_assert_lte(shader->size + 42, shader->max_size);
> +	memset(shader->code + shader->size, 0, 42 * sizeof(*shader->code));
> +	shader->size += 42;
> +
> +	return shader;
> +}
> diff --git a/tests/intel/gem_async_strided_copy_shader.c.gen.iga64_codes.c b/tests/intel/gem_async_strided_copy_shader.c.gen.iga64_codes.c
> new file mode 100644
> index 000000000..007696344
> --- /dev/null
> +++ b/tests/intel/gem_async_strided_copy_shader.c.gen.iga64_codes.c
> @@ -0,0 +1,118 @@
> +// SPDX-License-Identifier: MIT
> +// Generated using Intel Graphics Assembler 1.1.0-int
> +
> +#include "gpgpu_shader.h"
> +
> +#define MD5_SUM_IGA64_ASMS (3427f150badf61b54af989da47a35a16)
> +
> +static const uint32_t cts_l2g_int16_xehpg_code[] = {
> +	0x80030061, 0x7f054220, 0x00000000, 0x00000000, 0x80000065, 0x7f458220, 0x02000004,
> +	0xffffffc0, 0x80000065, 0x7f058110, 0x01000044, 0x00ff00ff, 0x80001a40, 0x7f458220,
> +	0x02007f44, 0x00000040, 0x80001940, 0x7f458220, 0x02007f44, 0x00000000, 0x8000195b,
> +	0x7f448220, 0x01017f44, 0x00607f04, 0x80030061, 0x04050220, 0x00100104, 0x00000000,
> +	0x80039031, 0x01140000, 0xa7fa7f0c, 0x02100000, 0x80003040, 0x7f458220, 0x01007f44,
> +	0x00400040, 0x80039131, 0x030c0000, 0xa5fa7f0c, 0x02100000, 0x00000060, 0x00000000,
> +	0x00000000, 0x00000000, 0x00000060, 0x00000000, 0x00000000, 0x00000000, 0x80033161,
> +	0x7f054220, 0x00000000, 0x00000000, 0x80000065, 0x7f458220, 0x02000004, 0xffffffc0,
> +	0x80001940, 0x7f458220, 0x02007f44, 0x00000000, 0x80039231, 0x05140000, 0xa7fa7f0c,
> +	0x02100000, 0x80030061, 0x1c050220, 0x00100004, 0x00000000, 0x80000966, 0x80018220,
> +	0x01008000, 0x04c004c0, 0xe8000901, 0x00110001, 0xe8002201, 0x00110001, 0x80830970,
> +	0x00018660, 0x350005a4, 0x00000000, 0x1183002e, 0x0000c000, 0x000001a8, 0x000001a8,
> +	0x00032041, 0x1d050660, 0x010005a4, 0x00100104, 0x80000061, 0x06854560, 0x00000000,
> +	0x00000000, 0x00031940, 0x20010660, 0x06101d04, 0x00000684, 0x80000040, 0x06858660,
> +	0x05000684, 0x00010001, 0x80030061, 0x08054560, 0x00000000, 0x00000000, 0x00033369,
> +	0x07058660, 0x05102000, 0x00060006, 0x80c31b70, 0x00010660, 0x56000684, 0x000005a4,
> +	0x61091b61, 0x00110800, 0x00030061, 0x0a050660, 0x00000824, 0x00000000, 0x00030061,
> +	0x0b050660, 0x00000844, 0x00000000, 0x00030061, 0x0c050660, 0x00000864, 0x00000000,
> +	0x00030061, 0x0d050660, 0x00000884, 0x00000000, 0x00030061, 0x0e050660, 0x000008a4,
> +	0x00000000, 0x00030061, 0x0f050660, 0x000008c4, 0x00000000, 0x00030061, 0x10050660,
> +	0x000008e4, 0x00000000, 0x61123461, 0x00110800, 0x00030061, 0x13050660, 0x00000824,
> +	0x00000000, 0x00030061, 0x14050660, 0x00000844, 0x00000000, 0x00030061, 0x15050660,
> +	0x00000864, 0x00000000, 0x00030061, 0x16050660, 0x00000884, 0x00000000, 0x00030061,
> +	0x17050660, 0x000008a4, 0x00000000, 0x00030061, 0x18050660, 0x000008c4, 0x00000000,
> +	0x00030061, 0x19050660, 0x000008e4, 0x00000000, 0x61110040, 0x02000702, 0x0003a331,
> +	0x00000000, 0xea08070c, 0x03900944, 0x00039431, 0x00000000, 0xea08110c, 0x03901244,
> +	0x01c3002e, 0x0000c002, 0xfffffe98, 0x00000010, 0x0003002f, 0x00004000, 0x00000000,
> +	0x00000010, 0xe8003301, 0x00110001, 0x80004531, 0x070c0000, 0xe03e1c0c, 0x00000000,
> +	0xa2080061, 0x00010038, 0x80011161, 0x08550000, 0x00001c5c, 0x00000000, 0x80032561,
> +	0x00010220, 0x00100704, 0x00000000, 0x8000a631, 0x00000000, 0x3008080c, 0x00000000,
> +	0x80000001, 0x00010000, 0xe0000000, 0x00000000, 0x1183002e, 0x0000c000, 0x00000158,
> +	0x00000158, 0x80000041, 0x20010660, 0x01000464, 0x00001c24, 0x80000049, 0x05050660,
> +	0x06000464, 0x00001c24, 0x00032041, 0x1f050660, 0x010005a4, 0x00100104, 0x00031a52,
> +	0x07040660, 0x010e0504, 0x04040104, 0x80000061, 0x06a54560, 0x00000000, 0x00000000,
> +	0x24201a41, 0x05100736, 0xa11e0049, 0x05100732, 0xa1071940, 0x06101e32, 0xa11a3740,
> +	0x06101f32, 0x24201a41, 0x0510074e, 0xa1070049, 0x0510074a, 0x80000040, 0x06a58660,
> +	0x050006a4, 0x00010001, 0x61071a69, 0x00600702, 0x611a0069, 0x00601a02, 0xe8003601,
> +	0x00110001, 0xa1081a40, 0x05100752, 0x00030052, 0x09048668, 0x06050704, 0x002005e4,
> +	0xe8003401, 0x00110001, 0x0003a931, 0x0a440000, 0xfa00088c, 0x06100000, 0xe8003801,
> +	0x00110001, 0x00039a31, 0x12440000, 0xfa00098c, 0x06100000, 0x80830070, 0x00010660,
> +	0x560006a4, 0x000005a4, 0x611b0040, 0x02001a02, 0xe8002901, 0x00110001, 0x00034731,
> +	0x00000000, 0xea081a0c, 0x03900a44, 0xe8002a01, 0x00110001, 0x00039831, 0x00000000,
> +	0xea081b0c, 0x03901244, 0x0183002e, 0x0000c002, 0xffffff28, 0x00000010, 0x0003002f,
> +	0x00004000, 0x00000000, 0x00000010, 0x80004b31, 0x070c0000, 0xe03e1c0c, 0x00000000,
> +	0xa2083661, 0x00010038, 0x80011161, 0x08550000, 0x00001c5c, 0x00000000, 0x80032b61,
> +	0x00010220, 0x00100704, 0x00000000, 0x8000ac31, 0x00000000, 0x3008080c, 0x00000000,
> +	0x80000001, 0x00010000, 0xe0000000, 0x00000000, 0x80000041, 0x20010660, 0x01000584,
> +	0x000005c4, 0x00032141, 0x09050660, 0x01000644, 0x00100304, 0x80003749, 0x0a050660,
> +	0x06000584, 0x000005c4, 0xe8002001, 0x00110001, 0x00031a40, 0x09050660, 0x01100904,
> +	0x00100204, 0x80001a41, 0x20010220, 0x01001c24, 0x00000a04, 0x220b0049, 0x0a111c23,
> +	0x24201b41, 0x09610626, 0x80c30070, 0x00018660, 0x150005c4, 0x00000000, 0xa1090049,
> +	0x09010622, 0x80000041, 0x20010660, 0x01000644, 0x00000624, 0x80000049, 0x0c050660,
> +	0x06000644, 0x00000624, 0x62061e69, 0x00610ba2, 0x22201a41, 0x06110c1e, 0x6220006c,
> +	0x01f1055a, 0x620d006c, 0x01f10a02, 0x00030040, 0x21050660, 0x01100904, 0x00100104,
> +	0x80001d40, 0x06e50660, 0x060006c4, 0x00000604, 0xa2220049, 0x06110c1a, 0x01c3002e,
> +	0x0000c000, 0x00000278, 0x00000278, 0x00431c70, 0x00010220, 0x52102104, 0x00000584,
> +	0x80000061, 0x0a054990, 0x00000000, 0x00000000, 0x80001b41, 0x20010220, 0x010005c4,
> +	0x00002204, 0x80000061, 0x0b054990, 0x00000000, 0x00000000, 0x01431270, 0x00010560,
> +	0x16000a04, 0x00002004, 0x8000006c, 0x20258660, 0x050005c4, 0x001f001f, 0x80003c49,
> +	0x08050222, 0x020005c4, 0x00002204, 0x11431170, 0x00010120, 0x52000b04, 0x00002004,
> +	0xe2070061, 0x00112004, 0x80001c41, 0x20010260, 0x01002204, 0x00002024, 0x80000049,
> +	0x09050260, 0x06002204, 0x00002024, 0x80001b61, 0x20450220, 0x00000704, 0x00000000,
> +	0xa2201a40, 0x0911089a, 0x1143002e, 0x0000c000, 0x00000350, 0x000001a8, 0x00030041,
> +	0x20010220, 0x010005c4, 0x00202104, 0x3e080049, 0x2101056b, 0x00030061, 0x25054560,
> +	0x00000000, 0x00000000, 0xe1070061, 0x00102004, 0x80030041, 0x20010260, 0x01102104,
> +	0x00002024, 0x00030049, 0x09050260, 0x06102104, 0x00002024, 0x61231b61, 0x00100700,
> +	0xa1241940, 0x09000802, 0x3e26114e, 0x2010232b, 0x61070069, 0x00602102, 0x00031b52,
> +	0x24040228, 0x020a2000, 0x20642404, 0x3e27004e, 0x22102103, 0x61081b40, 0x02000702,
> +	0x00431a70, 0x00010220, 0x52102704, 0x00000584, 0x00030040, 0x25050220, 0x02102000,
> +	0x00102504, 0xe8003d01, 0x00110001, 0x00034f31, 0x09440000, 0xea00070c, 0x02100000,
> +	0xe8003e01, 0x00110001, 0x0003b031, 0x11440000, 0xea00080c, 0x02100000, 0x01431970,
> +	0x00010660, 0x16102504, 0x00002004, 0xe8003801, 0x00110001, 0x61193469, 0x00602302,
> +	0x00031952, 0x1a040660, 0x060606c4, 0x19050604, 0x11430070, 0x00010220, 0x52102504,
> +	0x00002004, 0x00030052, 0x1b048660, 0x060d06e4, 0x00201904, 0xe8002f01, 0x00110001,
> +	0x0003bd31, 0x00000000, 0xfa081a8d, 0x07900944, 0xe8002001, 0x00110001, 0x00039e31,
> +	0x00000000, 0xfa081b8d, 0x07901144, 0x1143002e, 0x0000c000, 0x000001e0, 0x00000038,
> +	0x61230061, 0x00102600, 0x00030061, 0x21050660, 0x00102704, 0x00000000, 0x80000020,
> +	0x00004000, 0x00000000, 0xfffffed8, 0x0003002f, 0x00004000, 0x00000000, 0x000001a8,
> +	0x00031b70, 0x00010220, 0x52102104, 0x00000584, 0x80000061, 0x04c54990, 0x00000000,
> +	0x00000000, 0x80000061, 0x05054990, 0x00000000, 0x00000000, 0x01031270, 0x00010560,
> +	0x160004c4, 0x00002004, 0x11031170, 0x00010120, 0x52000504, 0x00002004, 0x1103002e,
> +	0x0000c000, 0x00000148, 0x00000148, 0x00030061, 0x28054560, 0x00000000, 0x00000000,
> +	0x3e29004e, 0x22102103, 0x61070069, 0x00602102, 0x00031a70, 0x00010220, 0x52102904,
> +	0x00000584, 0x00030040, 0x28050220, 0x02102000, 0x00102804, 0xe8003c01, 0x00110001,
> +	0x61081b40, 0x02000702, 0x00000001, 0x00014200, 0x20000000, 0x00002002, 0x00034331,
> +	0x09440000, 0xea00070c, 0x02100000, 0x01031a70, 0x00010660, 0x16102804, 0x00002004,
> +	0x00000001, 0x00014200, 0x20000000, 0x00004004, 0x0003a531, 0x11440000, 0xea00080c,
> +	0x02100000, 0xe8003801, 0x00110001, 0x00033452, 0x19040660, 0x060606c4, 0x07050604,
> +	0x00030052, 0x1a048660, 0x060d06e4, 0x00200704, 0x11030070, 0x00010220, 0x52102804,
> +	0x00002004, 0xe8002301, 0x00110001, 0x0003b131, 0x00000000, 0xfa08198d, 0x07900944,
> +	0xe8002501, 0x00110001, 0x0003a231, 0x00000000, 0xfa081a8d, 0x07901144, 0x1103002e,
> +	0x0000c000, 0x00000030, 0x00000030, 0x00030061, 0x21050660, 0x00102904, 0x00000000,
> +	0x80000020, 0x00004000, 0x00000000, 0xfffffee8, 0x0003002f, 0x00004000, 0x00000000,
> +	0x00000010, 0x80004631, 0x070c0000, 0xf83e1c0c, 0x00040000, 0xa2083c61, 0x00010038,
> +	0x80011161, 0x08550000, 0x00001c5c, 0x00000000, 0x80032661, 0x00010220, 0x00100704,
> +	0x00000000, 0x8000a731, 0x00000000, 0x3008080c, 0x00000000, 0x80000001, 0x00010000,
> +	0xe0000000, 0x00000000, 0x00000001, 0x00014200, 0x20000000, 0x00002002, 0x80004931,
> +	0x090c0000, 0xe03e1c0c, 0x00000000, 0xa20a0061, 0x00010038, 0x80011161, 0x0a550000,
> +	0x00001c5c, 0x00000000, 0x80032961, 0x00010220, 0x00100904, 0x00000000, 0x8000aa31,
> +	0x00000000, 0x30080a0c, 0x00000000, 0x80000001, 0x00010000, 0xe0000000, 0x00000000,
> +	0x647f0061, 0x00101c00, 0x80000931, 0x00000004, 0x30207f0c, 0x00000000, 0x00000060,
> +	0x00000000, 0x00000000, 0x00000000, 0x80040061, 0x00014220, 0x00000000, 0x9ca64d43,
> +	0x80040061, 0x00014220, 0x00000000, 0x6ff697e4, 0x80040061, 0x00014220, 0x00000000,
> +	0x00000000, 0x80040061, 0x00014220, 0x00000000, 0x00000001,
> +};
> +
> +struct iga64_template const iga64_code_gem_async_strided_copy_neo_cts_l2g_int16[] = {
> +	{ .gfx_ver = 1250, .size = 726, .code = cts_l2g_int16_xehpg_code },
> +	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) { 0 } },
> +};
> diff --git a/tests/meson.build b/tests/meson.build
> index f543e955e..70bf45669 100644
> --- a/tests/meson.build
> +++ b/tests/meson.build
> @@ -98,6 +98,7 @@ intel_i915_progs = [
>  	'gen3_render_mixed_blits',
>  	'gen3_render_tiledx_blits',
>  	'gen3_render_tiledy_blits',
> +	'gem_async_strided_copy',
>  	'gem_bad_reloc',
>  	'gem_barrier_race',
>  	'gem_basic',
> @@ -390,6 +391,7 @@ endif
>  
>  # Extra sources used on core and Intel drivers
>  extra_sources = {
> +	'gem_async_strided_copy': [join_paths('intel', 'gem_async_strided_copy_shader.c')],
>  	'core_hotunplug': [ 'core_hotunplug.c' ],
>  	'dumb_buffer': ['dumb_buffer.c' ],
>  	'testdisplay': [ 'testdisplay_hotplug.c' ],
> -- 
> 2.43.0
> 
