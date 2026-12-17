Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D81606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkxusBQ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE96A113165;
	Thu, 17 Dec 2026 16:45:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88C4010EE2F
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797525883; x=1829061883;
 h=from:date:message-id:subject:to:cc;
 bh=Ef/o62wCNMoSuXCWb+PfOOch7OgTyIKcuycuSdutp8U=;
 b=CkxusBQ3y+QJjh2b7New3kk78Da+weB7A0VuRkUwpTMSJL2LUBQowSJZ
 a2P6T/k3KU39rS6W8jWMYsgnQ6mcrLTLEYO1TgY7X2MNhPJnHyTwaVnCG
 JLa0LVQlcJBcDyOUrtgn6w8uLiGU6PCTqZmbkwTXr8FEw0OTOstHx21hf
 yPRptYILJbKWQfjS/O//pEAAIiVX1i4OR2653923TsvMAD6VoU4GU+wO1
 z4gOI2f6UzuOOarAm/zoyZ4o0GLhdqnW879VQTSH5UjbfODfAdPxpcv5r
 PgvRLbNWBp4Z/4SeIXgpgbNNVjTw0s+MQ2Ym3eue5BeyKVbFB04RBt2PQ w==;
X-CSE-ConnectionGUID: rMxjywL7Q3SGl+G6yXeZIg==
X-CSE-MsgGUID: bZ/zRTynRrW0g15puh9PWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6669029"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6669029"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:44:41 -0800
X-CSE-ConnectionGUID: w5JKZIQWQd60/pLTYaS5Lw==
X-CSE-MsgGUID: OyZFvlbyT0ye+70XiFQDBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17975144"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.236])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:44:40 -0800
From: kamil.konieczny@linux.intel.com
Date: Thu, 17 Dec 2026 17:44:38 +0100
Message-ID: <227b80137ff196a3004e45735b906281@linux.intel.com>
Subject: [ANNOUNCE] igt-gpu-tools 2.7
To: xorg-announce@lists.x.org
Cc: xorg@lists.x.org, igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,PP_MIME_FAKE_ASCII_TEXT,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>


-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

A new igt-gpu-tools release is available with the following changes:

Release 2.7 (2026-12-17)
- ------------------------

General changes:

- - Swati Sharma is a new maintainer.

- - New libzstd build dependency. (Jan Maslak)

- - Two optional dependencies libnl and libnl_genl (Generic Netlink) are needed
  for building xe_err_injection test. (Ravi Kishore Koppuravuri)

Runner changes:

- - Decode kmsg escapes for dmesg regex in resultgen. (Shuicheng Lin)

Library changes:

- - Extended PCI ids for Crescent Island (CRI), PantherLake (PTL), NovaLake-P and
  NovaLake-S. (Himanshu Girotra)

- - Improved KMS pixel blend mode property selection. (Icenowy Zheng)

- - Added generic compute dispatch and copy_dword for amdgpu. (Junhua Shen)

- - Added support of gfx13 amdgpu family ID. (Sunil Khatri)

- - For Xe2+ platforms retrive GPU IP version via GMD_ID. (Xin Wang)

Test changes:

- - Add Xe OA unbind/rebind test with an open OA stream. (Umesh Nerlige Ramappa)

- - Improvements and fixes for KMS tests. (Mark Yacoub)

- - Added new subtests for out-of-band access exception. (Andrzej Hajda)

- - Improved Xe PM residency measuring. (Zongyao Bai)

- - Improved spinner for Xe3p platforms. (Rodrigo Vivi)

- - Fixes for KMS tests. (Lin Tzu Yang, Gil Dekel)

- - New test for Platform Monitoring Technology (PMT) with the telemetry and
  crashlog for CRI and BMG. (Michael J. Ruhl)

- - New GPU-agnostic test for GEM_CHANGE_HANDLE ioctl. (Vitaly Prosyak and
  David Francis)

- - New amdgpu unified-interface ioctl fuzz coverage. (Vitaly Prosyak)

- - New amdgpu suspend/resume test. (Vitaly Prosyak)

- - New tests for AMD SPM (Streaming Performance Monitor). (Vitaly Prosyak)

- - Improved KMS colorop tests. (Alex Hung)

- - Added simple compute-shader test for panthor. (Daniel Stone)

- - New tests for imagination PowerVR. (Luigi Santivetti, Brajesh Gupta and
  Gyeyoung Baek)

- - Extended KMS plane test with max upscaling, max downscaling and rotation.
  (Juha-Pekka Heikkila)

- - New Xe test for Compute Un/Correctable Error injection. (Ravi Kishore
  Koppuravuri)

- - Added coredump decode validation subtests for Xe error capture. (Jan Maslak)

- - New amdgpu test for AMDGPU_GEM_LIST_HANDLES ioctl. (Tvrtko Ursulin)

- - Added cold-reset wedge subtest for Xe. (Sk Anirban)

- - New Xe SR-IOV test to verify limited access to the registers on VFs. (Piotr
  Piórkowski and Lukasz Laguna)

- - Added check for colorop properties on active color pipelines. (Melissa Wen)

- - New MSM buffer objects tests. (Jitta Vignan, Sri Vidya Patrayani)

- - Improved Xe exec threads handling reset rejection in multi-queue hang.
  (Nishit Sharma)

- - Extend Xe PAT testing for a new device-cache policy XA (WB Transient App)
  for Xe3p. (Gustavo Sousa)

- - Added KMS chamelium HPD subtests for runtime suspended D3hot. (Pranay Samala)

- - Improved panthor dev_query buffer size tests. (Deborah Brouwer)

- - New amdgpu MES reset test. (Vitaly Prosyak and Jatin Kataria)

- - New Xe RAS test for the Intel GPU health state. (Soham Purkait)

- - New sriov_pci_config for VF core config. (Piotr Piórkowski)

- - Added check for crtc/output combinations for background-color. (Swati Sharma)

- - New subtests for tbt-alt and direct link for Thunderbolt dock. (Kunal Joshi)

- - New amdgpu sdma atomic-loop user queue reset subtest. (Jesse Zhang)

- - New Xe test for sync file access post queue destruction. (Tvrtko Ursulin)

Tools changes:

- - Improved intel_gpu_top to work on Virtual Machine with vfio and iGPU
  passthrough. (Kamil Konieczny)

- - Added accelerator devices to gputop. (Gyeyoung Baek)

- - Added Tile64 to intel_tiling_detect. (Zbigniew Kempczyński)

- - Added support for parallel multi-VM busy migration in vmtb. (Adam Miszczak)


And many other bug fixes, improvements, cleanups and new tests.



Adam Miszczak (11):
      tools/vmtb: Introduce asynchronous VM state save/load functions
      tools/vmtb: Rework VF scheduler provisioning
      tools/vmtb: Align driver/device layer with current xe SR-IOV interfaces
      tools/vmtb: Fix guest timeout handling and PCI BDF matching
      tools/vmtb: Add pre-test environment cleanup
      tools/vmtb: Add VM dmesg wait support
      tools/vmtb: Extend IGT and WSIM executors
      tools/vmtb: Support parallel multi-VM busy migration
      tools/vmtb: Skip double migration tests on no-debug config
      tools/vmtb: Reconfigure tests setup
      tools/vmtb: Add VMTB BMG and PTL testlists

Alex Hung (8):
      benchmarks/gem_wsim: Preserve const qualifiers
      tools/intel_reg_spec: Preserve const qualifiers
      lib: Preserve string const qualifiers
      tests/intel/i915_pm_sseu: Preserve const qualifiers
      tests/msm/msm_mapping: Keep parser buffers writable
      tests/kms_colorop: skip early when no pipeline fits
      tests/kms_colorop: set up subtest groups on demand
      tests/kms_colorop: check writeback formats first

Andrzej Hajda (23):
      lib/gpu_cmds: use proper surface format for all platforms
      lib/shaders: remove explicit regioning and channel offsets
      tests/intel/xe_prefetch_fault: remove explicit regioning and channel offsets
      lib/gpgpu: re-generate shaders
      tests/intel/xe_prefetch_fault: re-generate shaders
      scripts/generate_iga64_codes: do not check/rebuild on cross-build env
      scripts/generate_iga64_codes: add custom IGA64 flags support
      lib/gpgpu_shader: calculate maximum number of concurrent threads
      lib/gpgpu_shader: replace igt_require with igt_assert in emit_iga64_code
      lib/gpgpu_shader: remove explicit suppress breakpoint param
      tests/intel/xe_exec_sip: simplify illegal assembly
      tests/intel/xe_exec_sip: add out-of-band exception tests
      tests/intel/xe_exec_sip: refactor code for future tests
      lib/gpgpu_shader: remove VRT dependency in EOT shader
      lib/gpu_cmds: pass shader to xe*_fill_interface_descriptor
      lib/gpu_cmds: pass shader to xehp_emit_state_compute_mode
      lib/gpu_cmds: allow configure SLM and GRF settings per test in generic way
      lib/iga64_macros: fix caching policy for load/store on xe2 platforms
      lib/iga64_macros: provide non-regioning version of payload macros
      lib/iga64_macros: use stateless A64 addressing for xe-xe3 sends
      lib/gpgpu_shader: add platform agnostic shader exception config
      lib/gpgpu_shader: fix arguments in intel_bb_exec call
      lib/gpgpu_shader: do not add sync.nop after nop instruction

Ashutosh Dixit (1):
      tools/xe-perf-recorder: Wait for mmio-trigger-report

Aurabindo Pillai (1):
      tests/amdgpu/amd_hotplug: Check sleep statistics before suspend

Balasubramani Vivekanandan (1):
      lib/pciids: sync with kernel commit 78b2ef7a0c02

Brajesh Gupta (4):
      lib/igt_pvr: Update general heap allocation interface to pass flags
      imagination: Skip CPU access flag for a few Render related allocations
      drm_uapi/imagination: Sync with drm-next
      tests/imagination: Add query Firmware information test

Caden Chien (3):
      tests/amdgpu: add VPE version identification to command objects
      tests/amdgpu: add blit test for VPE3
      tests/amdgpu: refactor job setup of VPE blit tests

Chaitanya Kumar Borah (5):
      lib/igt_eld: Avoid asserting on malformed SAD fields
      tests/intel/xe_fault_injection: Reload audio driver on exit
      tests/intel/xe_configfs: Reload audio driver on exit
      tests/intel/xe_survivability: Reload audio driver on exit
      lib/igt_eld: Log module load state when no eld# nodes are found

Daniel Stone (4):
      panthor: Use all available GPU cores
      panthor: Add igt_panthor_get_arch() helper
      panthor: Add more CSF instructions
      panthor: Add simple compute-shader test

Daniele Ceraolo Spurio (1):
      tests/intel/xe_fault_injection: drop xe_wopcm_init subtest

David Francis (1):
      tests/intel: Add edge case and race condition tests for GEM_CHANGE_HANDLE

Deborah Brouwer (2):
      panthor: Return size from PANTHOR_DEV_QUERY
      panthor: test dev_query buffer size variations

Dmitry Baryshkov (1):
      tests/amdgpu: insert pause mnemonic only on x86 / x86_64 platforms

Dnyaneshwar Bhadane (2):
      tests/intel/xe_cw_post_sync: Destroy exec queue and vm on cleanup
      tests/intel/xe_exec_queue_property: Destroy vm and exec queue on test exit

Dominik Grzegorzek (1):
      lib/gpgpu_shader: allow to set exceptions per context

Gil Dekel (3):
      tests/kms_hdr: Use /dev/kmsg in invalid-hdr
      lib/igt_kms: Reset leftover COLOR_PIPELINE
      lib/igt_kms: Reset connector Colorspace

Gustavo Sousa (13):
      lib/igt_core: Check if helper proc was alive before kill()
      lib/igt_aux: Call pw-reserve with execlp()
      lib/xe: Move lib/intel_wa to lib/xe/xe_wa
      lib/xe: Make debugfs_file_has_wa() aware of the debugfs file layout
      lib/xe: Gather workarounds debugfs dumps in a cache struct
      lib/xe: Cache workaround information in xe_device
      lib/xe: Return boolean from xe_wa()
      lib/xe: Assert that cache is available for xe_wa()
      tests/intel/xe_pat: Adapt pat_entry_is_wb() to Xe3p
      lib/xe: Add xe_wa_from_cache()
      lib/intel_pat: Encapsulate management of xe_device's pat_cache
      lib/intel_pat: Pass xe_device to xe_get_pat_config()
      intel: Implement Wa_14026539277

Gyeyoung Baek (4):
      tests/imagination: Add VM map and remap tests
      lib/igt_drm_clients: Track clients by dev_t instead of DRM minor
      lib/igt_drm_clients: Also scan accel device nodes
      tools/gputop: Show device node and driver name in client header

Harry Wentland (1):
      tests/kms_colorop: use nearest neighbor scaling for all planes

Himanshu Girotra (6):
      lib/pciids: sync with kernel commit 682b943f1547
      Revert "intel-ci: Allow PXP negative testing on CRI"
      lib/intel_compute: Enable TG preemption for Xe3p_XPC 35.11
      tests/intel-ci: Unblock compute-threadgroup-preempt on CRI
      tests/intel/xe_exec_mix_modes: Initialize spin_arg
      lib/pciids: sync with kernel commit 9df918656244

Hiresh Kumar Yadav (1):
      tests/intel/i915_pm_rpm: Print reason for skipping PC8 subtest

Icenowy Zheng (1):
      lib/igt_kms: Try all blend modes when resetting it

Jagmeet Randhawa (4):
      tests/intel/xe_vm: cover single-op binds reserving unused pgtable ops
      tests/intel/xe_exec_threads: Parametrise worker and queue counts
      tests/intel/xe_exec_threads: Allocate the exec queue arrays dynamically
      tests/intel/xe_exec_threads: Add multi-queue CGP_SYNC replay subtests

Jakub Kolakowski (1):
      tests/intel-ci: Update VF and VM blocklists

Jakub Legowski (1):
      lib/gpgpu_shader: Avoid overwriting shader registers in SIP

Jan Maslak (6):
      lib/intel_compute: Enable thread-group preemption on NVL-P
      lib/intel_compute: Restore support for graphics IP 20.02
      lib/intel_compute: Restore support for graphics IP 30.01
      lib/intel_compute: Restore support for graphics IP 30.05
      Dockerfile: Add libzstd build dependency
      tests/intel/xe_exec_capture: Add coredump decode validation subtests

Jan Sokolowski (1):
      tests/intel/xe_live_ktest: remove xe_eudebug from ktest list

Janusz Krzysztofik (2):
      tests/intel/gem_softpin: Skip safe-alignment without full-ppgtt
      tests/intel/gem_close_race: Skip offset probing without full-ppgtt

Jesse Zhang (11):
      tests/amdgpu: add sdma clean-hang user queue reset subtest
      tests/amdgpu: add sdma corrupted-header user queue reset subtest
      tests/amdgpu: add sdma atomic-loop user queue reset subtest
      include/drm-uapi/amdgpu: add queue id to user queue wait IOCTL
      lib/amdgpu: support a non-zero wptr offset in user_queue_create
      tests/amdgpu: add userq wptr-offset checks to amd_fuzzing
      tests/amdgpu: fix codestyle in amd_fuzzing
      lib/amdgpu: fix codestyle in amd_ip_blocks.c
      lib/amdgpu: wait for the dispatch and write back the caches on user queues
      lib/amdgpu: program COMPUTE_PGM_RSRC3 for gfx12 dispatches
      tests/amdgpu: add a shader dispatch test for user queues

Jia Yao (1):
      tests/intel/xe_exec_system_allocator: skip huge-page multi-process tests when memory is low

Jitta Vignan (4):
      tests/msm/msm_bo: Reorder info tests and clean up
      tests/msm/msm_bo: Add CACHED_COHERENT allocation test
      tests/msm/msm_bo: Add buffer mapping tests
      tests/msm/msm_bo: Add buffer free tests

Jonathan Cavitt (3):
      lib/igt_os: Fix igt_require_memory error messages
      tests/intel/xe_exec_queue_property: Free eq and vm after test
      intel-ci: Block xe_oa render test on CRI

Juha-Pekka Heikkila (11):
      lib/igt_fb: add igt_format_get_subsampling() function
      tests/kms_plane_scaling: add search for scaling limit
      tests/kms_plane_scaling: add plane-downscale-max-crc subtest
      tests/kms_plane_scaling: change plane-downscale-max-crc to do variations
      tests/kms_plane_scaling: add plane-upscale-max-crc subtest
      tests/kms_plane_scaling: run plane-*-max-crc on all pipes
      tests/kms_plane_scaling: add rotated plane-*-max-crc subtests
      tests/kms_plane_scaling: test overlay plane in plane-*-max-crc
      tests/kms_plane_scaling: scale overlay opposite to primary in max-crc
      tests/kms_plane_scaling: remove legacy subtests covered by max-crc tests
      tests/kms_plane_scaling: fix two plane commit

Junhua Shen (8):
      lib/amdgpu: document amdgpu_ring_context field contract
      lib/amdgpu: drop external BO from cmd_context
      lib/amdgpu: source packet operands from params and size the IB from pm4_size
      lib/amdgpu: add CONST_FILL packet type and pass caller fill value through
      tests/amdgpu: derive compute dispatch version from hw_ip_version_major
      tests/amdgpu: query KFD aperture node count before filling array
      lib/amdgpu: add generic compute dispatch and copy_dword helpers
      tests/amdgpu: replace execute_compute_dispatch with amdgpu_compute_copy_dword

Kamil Konieczny (13):
      Update MAINTAINERS
      runner/executor: Fix writing endtime
      lib/igt_platform_filter: Fix musl build
      lib/igt_chamelium_stream: Fix warn about discarded const
      runner/resultgen: Fix warn about discarded const
      tests/intel/xe_sriov_mmio_regs: Fix warn about discarded const
      tests/core_sysfs: Create listing while reading
      tests/core_sysfs: Fix logic for EIO and other fixes
      tests/core_sysfs: Correct typo
      tests/core_sysfs: Change prints to debug
      drm-uapi/drm: sync with kernel a1b6cf8e5e7e
      tools/intel_gpu_top: Create fall through for VMs with passthrough
      Update NEWS, bump version to 2.7

Karthik B S (2):
      tests/kms_setmode: Fix previous crtc mode lookup in joiner check
      lib/igt_kms: Add max uncompressed dotclock limit for non-joiner mode selection

Kolanupaka Naveena (2):
      intel-ci: Block xe_compute@eu-busy-10s test
      lib/gpgpu_shader: Define breakpoint bit as a macro

Kunal Joshi (13):
      lib/i915/i915_dp: add helpers for the allowed link configs debugfs
      tests/intel/kms_dp_link_training: use i915_dp_is_uhbr_rate()
      tests/intel/kms_dp_link_training: extract train_link_config()
      tests/intel/kms_dp_link_training: detect links that failed training
      tests/intel/kms_dp_link_training: use the lowest pixel clock mode
      tests/intel/kms_dp_link_training: train all allowed link configs
      lib/i915/i915_dp: add i915_dp_get_tc_mode()
      tests/intel/kms_dp_link_training: log the DP link inventory
      tests/intel/kms_dp_link_training: train each MST topology only once
      tests/intel/kms_dp_link_training: add tbt-alt and direct link subtests
      lib/igt_dp: add DPCD read helpers
      lib/igt_dp: add DPCD link status and channel coding checks
      tests/intel/kms_dp_link_training: check the link from the sink side

Lee Shawn C (2):
      Revert "tests/kms_vrr: Start virtual RR test above midpoint to avoid mode fallback"
      tests/kms_vrr: add top-down/bottom-up full range virtual RR subtests

Lin Tzu Yang (3):
      tests/kms_vblank: Query the pipe under test in the invalid subtest
      tests/kms_bw: Check is_atomic, not its address
      tests/kms_bw: Skip when pipe CRCs aren't supported

Luca Coelho (3):
      tests/kms_universal_plane: remove redundant is_intel_device() check
      tests/kms_cursor_crc: clean up after a failed subtest
      tests/kms_universal_plane: count FBs after the first commit

Luigi Santivetti (1):
      tests/imagination: add more heap info and static areas query tests

Lukasz Laguna (2):
      lib/igt_sriov_device: Add helpers to get SR-IOV function name
      intel-ci: Block igt@xe_sriov_mmio_regs.*

Maciej Patelczyk (1):
      lib/gpgpu_shader: Fix asm args in gpgpu_shader__end_system_routine_step_if_eq

Mallesh Koujalagi (2):
      tests/intel/xe_wedged: ignore expected CORE_COMPUTE error in dmesg
      tests/intel/xe_wedged: ignore expected GuC error in dmesg

Marcin Bernatowicz (2):
      tests/intel/xe_pmu: Provision VFs inside dynamic subtests
      tests/intel/xe_exec_reset: Wait for async GT reset before exiting

Mark Yacoub (22):
      tests/unigraf_lt: Restrict to Intel drivers
      tests/unigraf_lt: Optimize DP lane count validations
      tests/unigraf: Mitigate EDID cache races and zero-mode fallback panics
      tests/unigraf: Hoist static DP link rate bounds and purge eDP rate
      tests/kms_properties: Pass tests[i].atomic instead of tests->atomic
      tests/kms_explicit_fence: Call igt_require_pipe_crc() in fixture
      tests/kms_colorop: Free sw_transform_fb after pixel comparison
      tests/kms_plane_lowres: Guard intel_display_ver() behind is_intel_device()
      tests/kms_plane_lowres: Fix framebuffer leak when skipping a plane
      tests/kms_plane_multiple: Query cursor size via DRM caps
      tests/kms_plane_multiple: Fix FB leaks, seed, and latent 2-display bugs
      tests/kms_plane_multiple: Clamp n_planes to crtc->n_planes
      tests/kms_rotation_crc: Scope Intel-only requirements to Intel subtests
      tests/kms_rotation_crc: Remove unused format loop in test_plane_rotation
      tests/intel/kms_pm_dc: Load MSR lazily only for PC8+ subtests
      tests/kms_multipipe_modeset: Clean up CRCs, planes, outputs, and DRM fd
      lib/igt_kms: Add igt_assign_crtcs_for_outputs() helper
      tests/kms_multipipe_modeset: Use valid CRTC routing and add partial-pipe subtest
      tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth
      lib/igt_kms: Skip unsupported drivers in igt_get_crtc_current_bpc()
      tests/kms_hdr: Call igt_require_pipe_crc() in fixture
      tests/kms_hdr: Skip unsupported formats in test_hdr()

Matt Roper (1):
      lib/igt_core: Don't rely on debugfs for tracefs access

Melissa Wen (8):
      lib/igt_kms: clear colorop-changed flag after commit
      tests/kms_colorop_helper: only check if a given enum value exists
      tests/kms_properties: don't check colorop if no plane color pipeline prop
      tests/kms_properties: give non-primary planes their own fb
      lib/igt_kms: extend igt_plane_set_color_pipeline to accept Bypass
      tests/kms_properties: check colorop properties on active color pipelines
      tests/intel/kms_color_pipeline: move driver-specific test to intel's folder
      lib/igt_kms: add macros to iterate color pipelines and colorops

Michael J. Ruhl (2):
      test/intel/xe_pmt: Add testing for BMG PMT features
      test/intel/xe_pmt: Support CRI PMT

Naladala Ramanaidu (1):
      tests/kms_vrr: Limit LOBF FPS to half the panel refresh rate

Nishit Sharma (6):
      tests/intel/xe_exec_threads: handle reset rejection in multi-queue hang test
      tests/intel/xe_evict: reduce migration log volume in large threaded tests
      tests/intel/xe_exec_system_allocator: Skip reserved PAT madvise indices
      tests/intel/xe_madvise: bound VRAM overpressure by available RAM
      tests/intel/xe_exec_system_allocator: Limit driver debug logs in CI runs
      tests/intel/xe_exec_multi_queue: Limit driver debug logs in CI runs

Piotr Piórkowski (6):
      lib/igt_pci: Add raw configuration space helpers
      tests/sriov_pci_config: Add VF core config checks
      tests/sriov_pci_config: Add optional capability checks
      intel-ci: Block igt@sriov_pci_config.*
      tests/intel/xe_vm: Scale BO size in out-of-memory to available VRAM
      tests/intel/xe_sriov_mmio_regs: Add tests to verify registers on VFs

Pranay Samala (11):
      tests/kms_color: Fix simulation check placement
      tests/intel/kms_dirtyfb: Use a smaller fb on simulation
      lib/igt_pci: Add PCI Power Management capability register layout
      lib/igt_pm: Add PCI PME capability and D state accessors
      lib/igt_pm: Factor out power attribute path construction
      lib/igt_pm: Add power/wakeup accessors
      lib/igt_pm: Add power/wakeup_active_count accessor
      lib/igt_kms: Add drm_kms_helper.poll save/restore helpers
      tests/chamelium/kms_chamelium_hpd: Add HPD from runtime suspended D3hot
      tests/intel/kms_frontbuffer_tracking: Use small modes on simulation
      tests/intel-ci/chamelium-only.testlist: Update the chamelium testlist

Priyanka Dandamudi (3):
      tests/intel/xe: fix missing thread cleanups in several tests
      tests/intel/xe_render_copy: fix missing bufops cleanup
      tests/intel/xe: fix missing vm cleanups in tests

Ravi Kishore Koppuravuri (15):
      drm-uapi/drm_ras: Sync with kernel b2207d4c4e84
      lib/meson: Add libnl dependencies for DRM RAS support
      lib/igt_drm_ras_nl: Introduce DRM RAS Netlink interface library
      lib/igt_drm_ras_nl: add get_error_counter support
      lib/igt_drm_ras_nl: add get_error_threshold command support
      lib/igt_drm_ras_nl: add set_error_threshold command support
      tests/intel/xe_err_injection: Add Core Compute Uncorr Error injection
      lib/igt_drm_ras_nl: add event notify subscription and event wait support
      tests/intel/xe_err_injection: Add Core Compute Corr Error injection
      tests/intel/xe_err_injection: add CRI GPU requirement check
      tests/intel/xe_err_injection: regex to ignore AER messages in dmesg
      intel-ci: Block xe_err_injection tests
      drm-uapi/xe_drm: sync with kernel 69183b706206
      tests/intel/xe_err_injection: Ignore correctable error messages in dmesg
      tests/intel/xe_err_injection: Ignore correctable error threshold crossed warning

Ray Wu (5):
      tests/amdgpu/amd_replay: Read DPCD at the target offset
      tests/amdgpu/amd_replay: Fix test_mode checks
      tests/amdgpu/amd_replay: Fix inverted Replay state range checks
      tests/amdgpu/amd_replay: Require REPLAY_STATE_3 after settle
      tests/amdgpu/amd_replay: Fail on page flip errors

Rodrigo Vivi (3):
      lib/xe: Add helpers for MI_SEMAPHORE_WAIT_64
      lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64 when needed
      tests/intel/xe_pat: Use MI_SEMAPHORE_WAIT_64 when needed

Sanjay Yadav (2):
      lib/gpgpu_shader: assign num_threads_in_tg in fill_interface_descriptor
      lib/gpgpu_shader: add number_of_barriers for thread-group barrier support

Shekhar Chauhan (1):
      tests/xe_oa: OAM has broken stream on Xe3+

Shivtej Patil (4):
      lib/igt_sysfs: add vram d3cold threshold helpers
      tests/intel/xe_pm: add coverage for xe_device_sysfs
      Revert "tests/intel/xe_pm: add coverage for xe_device_sysfs"
      lib/igt_sysfs: fix uninitialized var in vram d3cold threshold helper

Shuicheng Lin (6):
      tests/intel/xe_tlb: Wait for the rebind before the second exec
      tests/intel/xe_exec_reset: Fix gt reset fault dmesg ignore regex
      tests/intel/xe_wedged: Fix wedged dmesg ignore regex
      tests/intel/xe_fault_injection: Avoid backslash escapes in dmesg ignore regex
      runner/resultgen: Decode kmsg escapes in ignored dmesg regex
      tests/intel/xe_compute: Use monotonic clock in loop-duration-2s

Sk Anirban (7):
      tests/intel/xe_survivability: update ignored dmesg regex
      tests/intel: Add helper to dump GT debug state on C6 wait failures
      tests/intel/xe_configfs: reuse pre-existing configfs group
      tests/intel/xe_wedged: ignore expected wedged dmesg
      tests/intel/xe_wedged: Add cold-reset wedge test
      intel-ci: Block cold-reset-wedged test
      tests/intel/xe_wedged: Fix DEVPATH check for cold-reset wedge

Sobin Thomas (1):
      tests/intel/xe_vm: skip overcommit tests when system memory is too low

Soham Purkait (3):
      tests/intel/xe_ras: Add test for GPU health indicator
      tests/intel/xe_configfs: Avoid leaking configfs device groups
      tests/intel/xe_survivability: Avoid leaking configfs device groups

Sowmiya S (1):
      tests/kms_force_connector_basic: Add skip reason for missing VGA/HDMI connector

Sri Vidya Patrayani (1):
      tests/msm/msm_bo: Add memory advice tests

Sunil Khatri (5):
      lib/amdgpu: add gfx13 family id
      lib/amdgpu: add support of sdmav8 new pkt requirement
      lib/amdgpu: add support of sdmav8 new pkt requirement
      lib/amdgpu: add support of sdmav8 new pkt requirement
      lib/amdgpu: add support of sdmav8 new pkt requirement

Suraj Kandpal (1):
      tests/kms_vrr: Let the pipe go idle before reading the DC3CO counter

Swati Sharma (8):
      tests/kms_color_pipeline: Skip CRC check for fixed matrix
      tests/kms_color: Check crtc/output combo in bg-color test
      tests/kms_color_pipeline: Test only first/last plane in simulation
      tests/kms_color_pipeline: Limit simulation to first/last planes
      lib/igt_aux: Add hibernate autoresume helper
      tests/intel/kms_hdmi_audio_bw: Use hibernate helper
      tests/intel/kms_hdmi_audio_bw: Gate hibernate test
      intel-ci: Block unsupported tiled plane scaling tests on NVL

Tangudu Tilak Tirumalesh (1):
      lib/gpgpu_shader: Add bb_sync to gpgpu_shader

Tejas Upadhyay (1):
      tests/intel/xe_sync_file: Fix driver_name expectation in sync_file_race

Tony Qi (1):
      lib/igt_fb: use cached copy for slow reads on amdgpu

Tvrtko Ursulin (4):
      tests/intel/xe_sync_file: Exercise sync file access post queue destruction
      include/drm-uapi: Update AMDGPU UAPI headers
      lib/amdgpu: preserve libdrm userq metadata compatibility
      tests/amd/gem_list_handles: Add basic test for DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES

Umesh Nerlige Ramappa (9):
      tests/intel/xe_pmu: Fix test to accept single VF configs
      tests/intel/xe_oa: Move device setup and teardown into helpers
      tests/intel/xe_oa: Add unbind/rebind test with an open OA stream
      tests/intel/xe_oa: Check that a removed device can't open OA streams
      tests/intel/xe_oa: Check OA buffer mmaps across unbind
      tests/intel/xe_oa: Check vm_ops->access on OA buffer mmaps across unbind
      tests/intel/xe_oa: Check that blocked OA stream waiters are woken up on unbind
      tests/intel/xe_oa: Add an exec queue variant to the unbind/rebind test
      tests/intel/xe_oa: Add an all OA units variant to the unbind/rebind test

Varun Gupta (1):
      tests/intel/xe_evict: Drop blanket skip when system memory < VRAM

Venkateswara Rao Muppidi (4):
      intel-ci: Add MULTIGPU-CRI to Xe blocklist
      intel-ci: Update CRI and NVL core blocklists
      intel-ci: Update blocklist for CRI core
      intel-ci: Update VF and VM blocklists

Ville Syrjälä (1):
      tests/intel/i915_pm_rpm: Stop setting the i915.mmio_debug modparam

Vinay Belgaumkar (2):
      lib/xe_gt: Add function to toggle efficient freq
      tests/intel/xe_gt_freq: Disable efficient freq using sysfs

Vitaly Prosyak (22):
      lib/amdgpu: don't verify dispatch results after a cancelled submission
      lib/amdgpu: add MES reset test helpers
      lib/amdgpu: add indirect buffer builders to command base
      tests/amdgpu: add native MES reset subtests
      tests/amdgpu: remove the x86 pause hint from value polling
      tests/amdgpu: skip queue-reset tests on Navi10/Vega20 with LOCKDEP
      tests/amdgpu/queue_reset: skip for all LOCKDEP enabled builds
      lib/amdgpu/amd_spm: add direct SPM capture library
      lib/amdgpu/compute_utils: add dispatch helpers needed by SPM capture
      lib/amdgpu/amd_spm: add GFX10/GFX11 cache-benchmark shader and descriptor hooks
      tests/amdgpu/amd_spm: add SPM capture test (CPF-busy, cache-hit, cache-benchmark)
      tests/amdgpu/amd_spm: log test steps to dmesg via igt_kmsg
      tests/amdgpu: add suspend/resume test (amd_suspend)
      tests/amdgpu/amd_fuzzing_kfd: fix skip==2 permissive IOCTL handling
      tests/amdgpu/amd_fuzzing: fix USERQ_WAIT zero-count and setup bugs
      tests/amdgpu/amd_fuzzing: support uint8_t fields in ioctl field-case helper
      tests/amdgpu/amd_fuzzing: add GEM_LIST_HANDLES, PROC_OPTIONS, UALINK_HANDLE, PROFILER fuzzing
      tests/amdgpu/amd_fuzzing: add missing AMDGPU_INFO query IDs
      tests/amdgpu: document SDL fuzz coverage inline instead of a standalone review
      lib/amdgpu: document known user_queue_create() GFX failure on unified interface
      tests/amdgpu: add unified-interface ioctl fuzz coverage
      tests/amdgpu/amd_unified_fuzzing: add userq-signal and dev-info-aperture fuzzing

Xin Wang (4):
      lib/igt_core: add igt_destructor helper macro
      lib/intel_device_info: make device info cache process-wide
      lib/intel_device_info: allow xe_query to override graphics version
      lib/intel_device_info: remove the graphics_rel from xe2+ devices

Zbigniew Kempczyński (5):
      lib/intel_bufops: Add support for Tile64 in software
      tools/intel_tiling_detect: Enable Tile64 detection
      lib/intel_chipset: Check pci device class for default device
      lib/igt_core: Reinit mutexes in igt_fork
      lib/gpgpu_fill: Pass inline data as a pointer to the struct

Zongyao Bai (6):
      lib/intel_batchbuffer: Destroy exec queue owned by intel_bb
      lib/xe/xe_gt: Add xe_gt_wait_c6_stable()
      tests/intel/xe_pm_residency: Wait for stable C6 before measuring
      tests/intel/xe_pmu: Wait for stable C6 in gt-c6-idle
      tests/intel/xe_vm: Remove bind-array-enobufs subtest
      tests/intel/xe_exec_system_allocator: skip evict subtests without VRAM

git tag: v2.7

https://xorg.freedesktop.org/archive/individual/app/igt-gpu-tools-2.7.tar.xz
MD5:  1224e3603c2f873443857604e5c1cd55  igt-gpu-tools-2.7.tar.xz
SHA1: 570f7f704742c6e878f4e4e0c6bc04589c032233  igt-gpu-tools-2.7.tar.xz
SHA256: 71081f7119321a4918e76db1cb68c8b70b50efde61a3ceb650e927ce5fe61c0d  igt-gpu-tools-2.7.tar.xz
SHA512: 6b575d79b329457d1e9d7a3e20c11252db46ea9d785ba9638d44e1108c19c5e2c5a78325e9b5da3dd838a23e93584445b9ea1d94b2a258e8a36268360a72ef74  igt-gpu-tools-2.7.tar.xz
PGP:  https://xorg.freedesktop.org/archive/individual/app/igt-gpu-tools-2.7.tar.xz.sig

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEETPf8JI3Czo80u+SPwwTEoxBABekFAmsj/lUACgkQwwTEoxBA
BemguxAA3Me6axf1Rv+QXAusCaNME//c7RDxbxXF4hlhXiaKr9tk1l0w4gudSWXZ
AB/neUE0TWja+MWcU5zaFu7OCjSxTGCtUxc7xcjbNKSBLGzJXHvq7Tkfk9+hq5G0
cVwd5IEHeU/l+yqGCEJEHl/LDGqvYJi2BJnVghnlvIiDEQHqFVU1gHHdy94fH+K5
m0FBB7HUYLZJEnWRyM8/pQ4713EUVd0EcGmbRjBWiZnMUQ3M7ZMaPjH9raAdRwUI
Z+8gu6Gll3wFFIPZd5aa/8BC0E6m9jsCmaYaau0qqbxykfrKRF9357fOedz0h/H7
3UWGP7BcIEbtCmeN5d/2Xs6oBhHHe0eGuuOxZsSBKF9/CiOFkXWVceWsygDEGI9S
8bMsvFZ7Bho+2ejfyRgxaVsnPbViFPe3lrkeNnVVRH6pkix8y6CJkzmMQmZ/CvGn
fXP979t4BR2Kejs99xhYgc7nvZ7MKfCClWYQH6iSGn9ZNPoUW0dUymbJQStsTeKu
sP7Ub6NlGqcnw4lp74pwPEIlPRq7hLjwr18F60XMcjUxrN9XS+R2B2Zp0tNlRKrO
jOM8yQCO2Y48rzDgu7Gr1Ayzr48oAE3E4YPz1CiLg+wEdSpVLUtSFieBFIswAg2Y
CEwp6RGxyPa9iN3sAlMmfu5vKNSQT2EBJUhlwhCc/W36wsmlLGA=
=uCFz
-----END PGP SIGNATURE-----
