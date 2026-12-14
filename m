Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C17606A685
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gywr+47y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9175410EC37;
	Mon, 14 Dec 2026 19:15:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C156A10E4B1
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 19:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797275632; x=1828811632;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=p/+RBihnSu5gbByGUvG6KQ70hHEHL+C2ytxfKjnHJhc=;
 b=Gywr+47yKxBhS/2mZZmJywCJDEq/qWF4Hs94MbFMBpWhfnQpBxqMtYhe
 Sq2u7UaKivdByOgkA3UGQ0sz2h6PIg978gtmpgGTlNasSPBsv+3yF1AuI
 Ozzfx6f8fs4OuLwPyvhWRF7MTWsYftVM2nIA/M0LZR/D62lQBHf0uCD1i
 va21WM4WJbJpddk9N8WZCx2iNA5TAYkh0pkm374AH/cHQLP8bxPXTxKb5
 oo12wK814cP8B3cYf8xqmSZ8x2c3wtKV7C6TWUAQ8oFAHj45abaLjghf6
 Uz6WGSeWyxZ3FTIZ09MUQxleytGlvIXcK62udzWjeMmGnkg1GueMLnK7N Q==;
X-CSE-ConnectionGUID: iUh9kjxaTE678U+JipOO3A==
X-CSE-MsgGUID: RjcpMJsUR6Wkau9sC8uPtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="605476"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="605476"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:13:52 -0800
X-CSE-ConnectionGUID: kt2Ao/t7QJeFBlJNTS6/Bw==
X-CSE-MsgGUID: XGqJnz7xRoO3pRqSV/osEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="17344761"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:13:50 -0800
Date: Mon, 14 Dec 2026 20:13:34 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Cc: igt-dev@lists.freedesktop.org, krzysztof.karas@intel.com, 
 krzysztof.niemiec@intel.com, jani.nikula@intel.com
Subject: Re: [PATCH i-g-t v2 3/3] Use ARRAY_SIZE() instead of open-coded
 sizeof(a) / sizeof(a[0])
Message-ID: <f4djexy2pe3vtaurwsefba6xt72og2nmvsmhn2ogslulrgxhqt@fpljtavirx3z>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 igt-dev@lists.freedesktop.org, krzysztof.karas@intel.com, 
 krzysztof.niemiec@intel.com, jani.nikula@intel.com
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
 <740f29536f1ca6b8f17f588d0d2c15e5ece1d3d5.1796904868.git.sebastian.brzezinka@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <740f29536f1ca6b8f17f588d0d2c15e5ece1d3d5.1796904868.git.sebastian.brzezinka@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,
On 2026-12-10 at 13:19:07 +0100, Sebastian Brzezinka wrote:
> Replace  array element count with the ARRAY_SIZE() helper from
> igt_macros.h, and include that header where it was not yet included.

This looks fine but maybe one of previous changes in igt core
or some other place makes internal igt test fail:

Summary of Failures:

3/519 igt-gpu-tools:lib igt_describe FAIL 0.17s killed by signal 6 SIGABRT

Ok:                514
Expected Fail:     4
Fail:              1

After setup, compile and run tests:
ninja -C build
meson test -C build --num-processes 4

Without your series all tests run without problems.


Regards,
Kamil

> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  benchmarks/gem_userptr_benchmark.c        | 9 +++++----
>  lib/i915/intel_decode.c                   | 6 +++---
>  lib/igt_infoframe.c                       | 5 +++--
>  lib/tests/igt_audio.c                     | 3 ++-
>  lib/tests/igt_hook.c                      | 3 ++-
>  lib/tests/igt_hook_integration.c          | 5 +++--
>  runner/resultgen.c                        | 3 ++-
>  tests/amdgpu/amd_vrr_range.c              | 3 ++-
>  tests/chamelium/kms_chamelium_audio.c     | 3 ++-
>  tests/intel/gem_eio.c                     | 2 +-
>  tests/intel/kms_busy.c                    | 2 +-
>  tests/intel/prime_mmap.c                  | 2 +-
>  tests/intel/xe_exec_queue_property.c      | 3 ++-
>  tests/intel/xe_sysfs_preempt_timeout.c    | 2 +-
>  tests/intel/xe_sysfs_scheduler.c          | 3 ++-
>  tests/intel/xe_sysfs_timeslice_duration.c | 2 +-
>  tests/kms_flip.c                          | 7 ++++---
>  tools/dpcd_reg.c                          | 4 +++-
>  tools/intel_vbt_decode.c                  | 4 ++--
>  19 files changed, 42 insertions(+), 29 deletions(-)
> 
> diff --git a/benchmarks/gem_userptr_benchmark.c b/benchmarks/gem_userptr_benchmark.c
> index 30472d26f..cba7b414f 100644
> --- a/benchmarks/gem_userptr_benchmark.c
> +++ b/benchmarks/gem_userptr_benchmark.c
> @@ -46,6 +46,7 @@
>  
>  #include "drm.h"
>  #include "i915_drm.h"
> +#include "igt_macros.h"
>  
>  #include "drmtest.h"
>  #include "intel_batchbuffer.h"
> @@ -310,7 +311,7 @@ static void do_impact_tests(unsigned int n, const char *pfix, const char *pfix2,
>  
>  static void test_impact_overlap(int fd, const char *prefix)
>  {
> -	unsigned int total = sizeof(nr_bos) / sizeof(nr_bos[0]);
> +	unsigned int total = ARRAY_SIZE(nr_bos);
>  	unsigned int subtest, i;
>  	uint32_t handles[nr_bos[total-1]];
>  	void *block = NULL;
> @@ -348,7 +349,7 @@ static void test_impact_overlap(int fd, const char *prefix)
>  
>  static void test_impact(int fd, const char *prefix)
>  {
> -	unsigned int total = sizeof(nr_bos) / sizeof(nr_bos[0]);
> +	unsigned int total = ARRAY_SIZE(nr_bos);
>  	unsigned int subtest, i;
>  	uint32_t handles[nr_bos[total-1]];
>  	void *ptr;
> @@ -405,8 +406,8 @@ static void test_multiple(int fd, unsigned int batch, int random)
>  	int i;
>  	unsigned long map_size = batch * BO_SIZE + PAGE_SIZE - 1;
>  
> -	assert(batch < (sizeof(handles) / sizeof(handles[0])));
> -	assert(batch < (sizeof(map) / sizeof(map[0])));
> +	assert(batch < ARRAY_SIZE(handles));
> +	assert(batch < ARRAY_SIZE(map));
>  
>  	ptr = mmap(NULL, map_size, PROT_READ | PROT_WRITE,
>  			MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
> diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
> index 330174b58..b720616bb 100644
> --- a/lib/i915/intel_decode.c
> +++ b/lib/i915/intel_decode.c
> @@ -258,7 +258,7 @@ decode_mi(struct intel_decode *ctx)
>  	}, *opcode_mi = NULL;
>  
>  	/* check instruction length */
> -	for (opcode = 0; opcode < sizeof(opcodes_mi) / sizeof(opcodes_mi[0]);
> +	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_mi);
>  	     opcode++) {
>  		if ((data[0] & 0x1f800000) >> 23 == opcodes_mi[opcode].opcode) {
>  			len = 1;
> @@ -348,7 +348,7 @@ decode_mi(struct intel_decode *ctx)
>  		return len;
>  	}
>  
> -	for (opcode = 0; opcode < sizeof(opcodes_mi) / sizeof(opcodes_mi[0]);
> +	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_mi);
>  	     opcode++) {
>  		if ((data[0] & 0x1f800000) >> 23 == opcodes_mi[opcode].opcode) {
>  			unsigned int i;
> @@ -552,7 +552,7 @@ decode_2d(struct intel_decode *ctx)
>  		return len;
>  	}
>  
> -	for (opcode = 0; opcode < sizeof(opcodes_2d) / sizeof(opcodes_2d[0]);
> +	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_2d);
>  	     opcode++) {
>  		if ((data[0] & 0x1fc00000) >> 22 == opcodes_2d[opcode].opcode) {
>  			unsigned int i;
> diff --git a/lib/igt_infoframe.c b/lib/igt_infoframe.c
> index 2e14fe70b..36fc06126 100644
> --- a/lib/igt_infoframe.c
> +++ b/lib/igt_infoframe.c
> @@ -24,6 +24,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <string.h>
>  
> @@ -51,7 +52,7 @@ static const int sampling_freqs[] = {
>  	192000,
>  };
>  
> -static const size_t sampling_freqs_len = sizeof(sampling_freqs) / sizeof(sampling_freqs[0]);
> +static const size_t sampling_freqs_len = ARRAY_SIZE(sampling_freqs);
>  
>  static const int sample_sizes[] = {
>  	-1, /* refer to stream header */
> @@ -60,7 +61,7 @@ static const int sample_sizes[] = {
>  	24,
>  };
>  
> -static const size_t sample_sizes_len = sizeof(sample_sizes) / sizeof(sample_sizes[0]);
> +static const size_t sample_sizes_len = ARRAY_SIZE(sample_sizes);
>  
>  bool infoframe_avi_parse(struct infoframe_avi *infoframe, int version,
>  			 const uint8_t *buf, size_t buf_size)
> diff --git a/lib/tests/igt_audio.c b/lib/tests/igt_audio.c
> index e57449856..ad7ebcbd5 100644
> --- a/lib/tests/igt_audio.c
> +++ b/lib/tests/igt_audio.c
> @@ -24,6 +24,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <stdlib.h>
>  
> @@ -38,7 +39,7 @@
>  
>  static const int test_freqs[] = { 300, 700, 5000 };
>  
> -static const size_t test_freqs_len = sizeof(test_freqs) / sizeof(test_freqs[0]);
> +static const size_t test_freqs_len = ARRAY_SIZE(test_freqs);
>  
>  #define TEST_EXTRA_FREQ 500
>  
> diff --git a/lib/tests/igt_hook.c b/lib/tests/igt_hook.c
> index 0328c3a3c..5f6b6fc31 100644
> --- a/lib/tests/igt_hook.c
> +++ b/lib/tests/igt_hook.c
> @@ -9,6 +9,7 @@
>  
>  #include "igt_core.h"
>  #include "igt_hook.h"
> +#include "igt_macros.h"
>  
>  static const char *env_var_names[] = {
>  	"IGT_HOOK_EVENT",
> @@ -20,7 +21,7 @@ static const char *env_var_names[] = {
>  	"IGT_HOOK_RESULT",
>  };
>  
> -#define num_env_vars (sizeof(env_var_names) / sizeof(env_var_names[0]))
> +#define num_env_vars ARRAY_SIZE(env_var_names)
>  
>  static int env_var_name_lookup(char *line)
>  {
> diff --git a/lib/tests/igt_hook_integration.c b/lib/tests/igt_hook_integration.c
> index 3b35065ab..6d8778f81 100644
> --- a/lib/tests/igt_hook_integration.c
> +++ b/lib/tests/igt_hook_integration.c
> @@ -9,6 +9,7 @@
>  #include <string.h>
>  
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> @@ -49,7 +50,7 @@ const char *pre_subtest_b_env[] = SUBTEST_ENV("pre-subtest", "b", "");
>  const char *post_subtest_b_env[] = SUBTEST_ENV("post-subtest", "b", "SUCCESS");
>  const char *post_test_env[] = TEST_ENV("post-test", "FAIL");
>  
> -#define num_env_vars (sizeof(pre_test_env) / sizeof(pre_test_env[0]))
> +#define num_env_vars ARRAY_SIZE(pre_test_env)
>  
>  static void set_fake_argv(const char *arg0, ...)
>  {
> @@ -64,7 +65,7 @@ static void set_fake_argv(const char *arg0, ...)
>  
>  	for (arg = arg0; arg != NULL; arg = va_arg(ap, typeof(arg))) {
>  		internal_assert(buf_size + strlen(arg) < sizeof(fake_argv_buffer));
> -		internal_assert((size_t)fake_argc < sizeof(fake_argv) / sizeof(fake_argv[0]));
> +		internal_assert((size_t)fake_argc < ARRAY_SIZE(fake_argv));
>  
>  		strcpy(fake_argv_buffer + buf_size, arg);
>  		fake_argv[fake_argc++] = fake_argv_buffer + buf_size;
> diff --git a/runner/resultgen.c b/runner/resultgen.c
> index 94cdd0e2e..f399a5885 100644
> --- a/runner/resultgen.c
> +++ b/runner/resultgen.c
> @@ -15,6 +15,7 @@
>  
>  #include "igt_aux.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "runnercomms.h"
>  #include "resultgen.h"
>  #include "settings.h"
> @@ -180,7 +181,7 @@ static void parse_result_string(const char *resultstring, size_t len, const char
>  	}
>  
>  	*result = NULL;
> -	for (i = 0; i < (sizeof(resultmap) / sizeof(resultmap[0])); i++) {
> +	for (i = 0; i < ARRAY_SIZE(resultmap); i++) {
>  		if (!strncmp(resultstring, resultmap[i].output_str, wordlen)) {
>  			*result = resultmap[i].result_str;
>  			break;
> diff --git a/tests/amdgpu/amd_vrr_range.c b/tests/amdgpu/amd_vrr_range.c
> index 0312e22c2..83856393f 100644
> --- a/tests/amdgpu/amd_vrr_range.c
> +++ b/tests/amdgpu/amd_vrr_range.c
> @@ -21,6 +21,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_device.h"
>  #include "igt_amd.h"
> @@ -206,7 +207,7 @@ static int find_test_edid_index(uint32_t connector_type)
>  {
>  	int i;
>  
> -	for(i = 0; i < sizeof(edid_database)/sizeof(edid_database[0]); ++i) {
> +	for (i = 0; i < ARRAY_SIZE(edid_database); ++i) {
>  		if (edid_database[i].connector_type == connector_type) {
>  			return i;
>  		}
> diff --git a/tests/chamelium/kms_chamelium_audio.c b/tests/chamelium/kms_chamelium_audio.c
> index f091c034b..4aaa11386 100644
> --- a/tests/chamelium/kms_chamelium_audio.c
> +++ b/tests/chamelium/kms_chamelium_audio.c
> @@ -34,6 +34,7 @@
>  
>  #include "igt_eld.h"
>  #include "igt_infoframe.h"
> +#include "igt_macros.h"
>  #include "kms_chamelium_helper.h"
>  
>  /**
> @@ -136,7 +137,7 @@ static const snd_pcm_format_t test_formats[] = {
>  };
>  
>  static const size_t test_formats_count =
> -	sizeof(test_formats) / sizeof(test_formats[0]);
> +	ARRAY_SIZE(test_formats);
>  
>  static void audio_state_init(struct audio_state *state, chamelium_data_t *data,
>  			     struct alsa *alsa, struct chamelium_port *port,
> diff --git a/tests/intel/gem_eio.c b/tests/intel/gem_eio.c
> index 81c9af101..9367b940c 100644
> --- a/tests/intel/gem_eio.c
> +++ b/tests/intel/gem_eio.c
> @@ -1175,7 +1175,7 @@ int igt_main()
>  		};
>  		unsigned int i;
>  
> -		for (i = 0; i < sizeof(waits) / sizeof(waits[0]); i++) {
> +		for (i = 0; i < ARRAY_SIZE(waits); i++) {
>  			igt_subtest_f("wait-%s", waits[i].name)
>  				test_wait(fd, 0, waits[i].wait);
>  
> diff --git a/tests/intel/kms_busy.c b/tests/intel/kms_busy.c
> index a8eb4bf33..6d89b5aa8 100644
> --- a/tests/intel/kms_busy.c
> +++ b/tests/intel/kms_busy.c
> @@ -535,7 +535,7 @@ int igt_main_args("e", NULL, help_str, opt_handler, NULL)
>  		igt_disallow_hang(display.drm_fd, hang);
>  	}
>  
> -	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(tests); i++) {
>  		struct gem_engine_properties saved_gpu_timeouts[GEM_MAX_ENGINES];
>  		int num_engines;
>  
> diff --git a/tests/intel/prime_mmap.c b/tests/intel/prime_mmap.c
> index 3cd727ed7..240fbff8a 100644
> --- a/tests/intel/prime_mmap.c
> +++ b/tests/intel/prime_mmap.c
> @@ -471,7 +471,7 @@ test_invalid_sync_flags(uint32_t region, uint64_t size)
>  
>  	igt_assert(__gem_create_in_memory_regions(fd, &handle, &size, region) == 0);
>  	dma_buf_fd = prime_handle_to_fd(fd, handle);
> -	for (i = 0; i < sizeof(invalid_flags) / sizeof(invalid_flags[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(invalid_flags); i++) {
>  		memset(&sync, 0, sizeof(sync));
>  		sync.flags = invalid_flags[i];
>  
> diff --git a/tests/intel/xe_exec_queue_property.c b/tests/intel/xe_exec_queue_property.c
> index 31a2ec2a7..e51790581 100644
> --- a/tests/intel/xe_exec_queue_property.c
> +++ b/tests/intel/xe_exec_queue_property.c
> @@ -31,6 +31,7 @@
>  #include <sys/types.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
> @@ -219,7 +220,7 @@ int igt_main()
>  
>  	const char *property[][3] = { {"timeslice_duration_us", "timeslice_duration_min", "timeslice_duration_max"},
>  	};
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	bool has_sysfs;
>  	int xe;
>  	int gt;
> diff --git a/tests/intel/xe_sysfs_preempt_timeout.c b/tests/intel/xe_sysfs_preempt_timeout.c
> index d8d297803..08c9f5b29 100644
> --- a/tests/intel/xe_sysfs_preempt_timeout.c
> +++ b/tests/intel/xe_sysfs_preempt_timeout.c
> @@ -186,7 +186,7 @@ int igt_main()
>  	const char *property[][3] = { {"preempt_timeout_us",
>  				       "preempt_timeout_min",
>  				       "preempt_timeout_max"}, };
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	int gt_count = 0;
>  	int fd = -1, sys_fd, gt;
>  	int engines_fd[MAX_GTS], gt_fd[MAX_GTS];
> diff --git a/tests/intel/xe_sysfs_scheduler.c b/tests/intel/xe_sysfs_scheduler.c
> index cbf25762a..edb6d6221 100644
> --- a/tests/intel/xe_sysfs_scheduler.c
> +++ b/tests/intel/xe_sysfs_scheduler.c
> @@ -44,6 +44,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  
>  #include "xe_drm.h"
> @@ -238,7 +239,7 @@ int igt_main()
>  	};
>  
>  	unsigned int store[MAX_GTS][XE_MAX_ENGINE_INSTANCE][3][3];
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	int gt_count = 0;
>  	int xe = -1;
>  	int sys_fd;
> diff --git a/tests/intel/xe_sysfs_timeslice_duration.c b/tests/intel/xe_sysfs_timeslice_duration.c
> index 661b4b747..187246bbe 100644
> --- a/tests/intel/xe_sysfs_timeslice_duration.c
> +++ b/tests/intel/xe_sysfs_timeslice_duration.c
> @@ -162,7 +162,7 @@ int igt_main()
>  	const char *property[][3] = { {"timeslice_duration_us",
>  				       "timeslice_duration_min",
>  				       "timeslice_duration_max"}, };
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	int gt_count = 0;
>  	int fd = -1, sys_fd, gt;
>  	int engines_fd[MAX_GTS], gt_fd[MAX_GTS];
> diff --git a/tests/kms_flip.c b/tests/kms_flip.c
> index 103f16f65..2e52becd0 100755
> --- a/tests/kms_flip.c
> +++ b/tests/kms_flip.c
> @@ -30,6 +30,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include "igt.h"
>  #include "i915/intel_drrs.h"
> @@ -2169,7 +2170,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
>  
>  		if (should_skip_ts_checks()) {
>  			igt_info("Skipping timestamp checks\n");
> -			for (i = 0; i < sizeof(tests) / sizeof(tests[0]); i++)
> +			for (i = 0; i < ARRAY_SIZE(tests); i++)
>  				tests[i].flags &= ~(TEST_CHECK_TS | TEST_VBLANK_EXPIRED_SEQ);
>  		}
>  		max_dotclock = igt_get_max_dotclock(drm_fd);
> @@ -2179,7 +2180,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
>  	igt_subtest("nonblocking-read")
>  		test_nonblocking_read(drm_fd);
>  
> -	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(tests); i++) {
>  		igt_describe("Basic test for validating modeset, dpms and pageflips");
>  		igt_subtest_with_dynamic_f("%s%s",
>  			      tests[i].flags & TEST_BASIC ? "basic-" : "",
> @@ -2195,7 +2196,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
>  	}
>  
>  	igt_fork_signal_helper();
> -	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(tests); i++) {
>  		/* relative blocking vblank waits that get constantly interrupt
>  		 * take forver. So don't do them. */
>  		if ((tests[i].flags & TEST_VBLANK_BLOCK) &&
> diff --git a/tools/dpcd_reg.c b/tools/dpcd_reg.c
> index 7d497e36a..12505efe7 100644
> --- a/tools/dpcd_reg.c
> +++ b/tools/dpcd_reg.c
> @@ -36,6 +36,8 @@
>  #include <limits.h>
>  #include <stdbool.h>
>  
> +#include "igt_macros.h"
> +
>  #define MAX_DP_OFFSET	0xfffff
>  #define DRM_AUX_MINORS	256
>  
> @@ -269,7 +271,7 @@ static int dpcd_dump(int fd)
>  	size_t count;
>  	int ret, i;
>  
> -	for (i = 0; i < sizeof(dump_list) / sizeof(dump_list[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(dump_list); i++) {
>  		count = dump_list[i].count ? dump_list[i].count: 1;
>  		ret = dpcd_read(fd, dump_list[i].offset, count);
>  		if (ret != EXIT_SUCCESS) {
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index 04d9df748..0f3325272 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -858,7 +858,7 @@ static const struct {
>  	{ DEVICE_TYPE_MIPI, "MIPI" },
>  };
>  static const int num_child_device_types =
> -	sizeof(child_device_types) / sizeof(child_device_types[0]);
> +	ARRAY_SIZE(child_device_types);
>  
>  static const char *child_device_type(unsigned short type)
>  {
> @@ -922,7 +922,7 @@ static const struct {
>  	{ .handle = DEVICE_HANDLE_LFP2, .name = "LFP2",                 },
>  };
>  static const int num_child_device_handles =
> -	sizeof(child_device_handles) / sizeof(child_device_handles[0]);
> +	ARRAY_SIZE(child_device_handles);
>  
>  static const char *child_device_handle(struct context *context,
>  				       uint16_t handle)
> -- 
> 2.56.1
> 
