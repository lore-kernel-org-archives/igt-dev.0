Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40E3606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ST4iMJZG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5231D10E19B;
	Sat, 12 Dec 2026 18:17:49 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1EE710E1F8
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:10 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1147559f8f.1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098469; x=1797703269; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O66RlgB3bVXjLBFKbDxmaYo2VPJOoDGUIUVRx4v/97w=;
 b=ST4iMJZGy5pC2tewCRciJGRVcZZzQ1KF24QUPfkrAeROtQDd9BHzWwkW4gQYAPC+O4
 peH8bGbDf6G9Vhd/scdD+9gnZvsZynDRuap/9Q+6J5S6FLnDL7bGs+IvU0oQJlk8B62z
 cXZ+VDvd6LTrNtL8UsdHhiSybUyyRUEPxdTmFgEaviqICEdtqRDNDSQFhQSYcdPwaoOH
 SBaiC6xjMu7EyUqUnYQ2SvFgyI16bePy6K1umPSHlcNuKTZ9fXhweKTgIXH7dPNzl7wq
 rYocx+7AsXyPg+S97I1+37ynun/EdeFkp1gssuW2tQp1eCGip2YAzgsObMg1bK4bP5jc
 lmoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098469; x=1797703269;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O66RlgB3bVXjLBFKbDxmaYo2VPJOoDGUIUVRx4v/97w=;
 b=0qOUo5I0WWy7fpeDSt+SDdXq5jpxEh0ZICPn9SGaFduqSB2O/vr6SU4Tt/YQfmEtKQ
 9GUBjRQcH5ZuxvSpjltaUCHSHGEg55SsuYNbAb0Xg8uhq/m9L0nD+i7DMpyeyBNu452A
 IXLeTBRpiUUWuIOoyxU2QFyBvpc4S7cV5SQRmS1TlcDldwMdwQgNCkPj5qXsFkFsxGMI
 yF01Zjcx0A/21087cPXfT5vJPLatAT13N7OQd1fNDb5qUZQ+i7v0LRWkLKe+5HuKUAxx
 4C5Ee03ORTjTKc52R50W77NYJhD3/e/E3DW5E8Z0FHxynu0hYJVINuTqoOuhmnusP1L5
 6W8w==
X-Gm-Message-State: APuU4Z+CGqqLVVtSSBX6pW0E09YGOAZPHz4iSyEDaThh7mxBBEdKH88c
 +2wvU9TusKD0yuaghKe7eJscJBW2XEm6lduUZ8aSba/PkknySNNl9PM6ozZz/MYT8Y8=
X-Gm-Gg: AZFdTZfuQlPbRsedi9fZ5zmz5Gh4QxNRMseg3NAZ++6NhvS+GT0OvgklrhLulW8EDzS
 hgga/kxSeG3nRFmFsteFn+Dyjolb6V0BNxglKiGHMs+InoFUVlabTfPoQIISoXH5lQFdxqz/jio
 Mp1znpSpIu7JoLfx6hiXC5xPKDCQqW+cKSEcFTMrI8+4936YekfuNUfCHPc4euKu2q38aadslRF
 uLpN+ab3QV96NPUwhovIHQ7TLx9/1P0K72GiClxDMWjzTchpJFo8A/54KJS+/t0swtE76ouwaVU
 NkksBja8FT3DnZng7/qQlhfBSEnX3QNX4xsExzr8HGRhyJ1IgA9mFnecTSMJSsT3YwBMdHZpeMT
 PvaEe8IKJHE2GSz6JrtUk4HNeji1JABVpfRXefYMUsNLSnjfOSdJIwkxRE8L31pTC3dpx4Qwe+V
 WR6XheywGjg5MOLERyhMFwXVVx2z+0iFKAb+fhbdhWY6tzZdmxkBCaH5zbhCpQI456ymmC+1yFz
 B+tr4wqbdvxcvEktnE9DY3ydhIxZjz5I6IP4TYecshFBODiSymHRio+XiufLdS/04XXxUMbrb4B
 JAeOAt/O0IDUopTwfhSfhE8c7bo/gjaAzEodwHjfnzdvQ5A6igWTvJxAV83791fIxlkRGSv1tva
 OAFYYUaDryenv
X-Received: by 2002:a05:600c:8b04:b0:4bc:1be9:99bc with SMTP id
 5b1f17b1804b1-4bc31c2b332mr64489355e9.12.1797098468843; 
 Sat, 12 Dec 2026 10:01:08 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:08 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 17/20] lib: Convert core helper doc comments to gtk-doc
 format
Date: Sat, 12 Dec 2026 17:59:48 +0000
Message-ID: <20261212175952.61212-18-lmamrikishvili01@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
References: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some doc comments in igt_core, igt_aux, igt_dir, igt_kmod, igt_fs,
igt_pm, igt_sysrq, igt_configfs and igt_facts use the "name: text" or
"name() - text" layout, which gtk-doc can't parse, and building docs
reports "Symbol name not found at the start of the comment block" for
them. Convert them to the gtk-doc layout: symbol line, parameters,
description, then Returns. Drop short descriptions that only repeat the
long description. The comment inside igt_facts_scan_pci_gpus() is not a
doc comment, so turn it into a plain "/*" comment.

While at it:
- BUILD_BUG_ON_INVALID, igt_assume, igt_ignore_warn, igt_main_args,
  igt_simple_main_args, igt_for_milliseconds,
  igt_emit_ignore_dmesg_regex(), igt_readn(): rename the parameters to
  match the macro or function
- igt_log_buffer_inspect(): move the parameters above the description
- igt_fork_shrink_helper(), igt_intel_driver_load(),
  igt_intel_driver_unload(), igt_trace(), igt_kmsg(): add the missing
  parameter lines
- igt_pm_print_pci_card_runtime_status(): drop @pci_dev, the function
  doesn't take it
- rename the prototype parameters in the headers to match the .c files:
  igt_fork_shrink_helper() (fd -> drm_fd), igt_audio_driver_load() and
  igt_audio_driver_unload() (whom -> who), igt_kunit() (name -> suite),
  igt_pm_enable_pci_card_runtime_pm() (i915 -> gfx)

No functional changes. This removes all "Symbol name not found" warnings
for these files from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/igt_aux.c      | 33 +++++++++++++++++++++------------
 lib/igt_aux.h      |  4 ++--
 lib/igt_configfs.c |  6 +++---
 lib/igt_core.c     | 22 +++++++++++++++-------
 lib/igt_core.h     | 37 ++++++++++++++++++++-----------------
 lib/igt_dir.c      | 33 ++++++++++++++++++++++-----------
 lib/igt_dir.h      |  8 ++++++--
 lib/igt_facts.c    |  2 +-
 lib/igt_fs.c       |  6 +++---
 lib/igt_kmod.c     | 18 +++++++++++++-----
 lib/igt_kmod.h     |  6 +++---
 lib/igt_pm.c       |  3 +--
 lib/igt_pm.h       |  2 +-
 lib/igt_sysrq.c    |  2 +-
 14 files changed, 112 insertions(+), 70 deletions(-)

diff --git a/lib/igt_aux.c b/lib/igt_aux.c
index dec8073d3..b8ed60ee0 100644
--- a/lib/igt_aux.c
+++ b/lib/igt_aux.c
@@ -407,6 +407,7 @@ __noreturn static void shrink_helper_process(int fd, pid_t pid)
 
 /**
  * igt_fork_shrink_helper:
+ * @drm_fd: A drm file descriptor
  *
  * Fork a child process using #igt_fork_helper to force all available objects
  * to be paged out (via i915_gem_shrink()).
@@ -1661,9 +1662,11 @@ static bool get_process_ids(struct igt_process *prcs)
 }
 
 /**
- * igt_is_mountpoint() - Check if a path is a mounted filesystem
+ * igt_is_mountpoint:
  * @path: Root directory to test
  *
+ * Check if a path is a mounted filesystem.
+ *
  * Returns: true if @path is the root of a mounted filesystem
  */
 bool igt_is_mountpoint(const char *path)
@@ -1946,9 +1949,11 @@ __igt_lsof(const char *dir)
 }
 
 /**
- * igt_lsof: Lists information about files opened by processes.
+ * igt_lsof:
  * @dpath: Path to look under. A valid directory is required.
  *
+ * Lists information about files opened by processes.
+ *
  * This function mimics (a restrictive form of) lsof(8), but also shows
  * information about opened fds.
  */
@@ -2106,13 +2111,14 @@ void pipewire_pulse_stop_reserve(void)
 }
 
 /**
- * __igt_lsof_audio_and_kill_proc() - check if a given process is using an
- *	audio device. If so, stop or prevent them to use such devices.
- *
+ * __igt_lsof_audio_and_kill_proc:
  * @proc_info: process struct, as returned by readproc()
  * @proc_path: path of the process under procfs
  * @pipewire_pulse_pid: PID of pipewire-pulse process
  *
+ * Check if a given process is using an audio device. If so, stop or
+ * prevent them to use such devices.
+ *
  * No processes can be using an audio device by the time it gets removed.
  * This function checks if a process is using an audio device from /dev/snd.
  * If so, it will check:
@@ -2363,7 +2369,7 @@ bool igt_allow_unlimited_files(void)
 }
 
 /**
- * vfs_file_max: report maximum number of files
+ * vfs_file_max:
  *
  * Get the global system-wide maximum of open files the kernel allows,
  * by reading /proc/sys/fs/file-max. Fails the current subtest if
@@ -2398,9 +2404,10 @@ void *igt_memdup(const void *ptr, size_t len)
 }
 
 /**
- * igt_wait_and_close: helper to wait on a fence-fd and then close it
- *
+ * igt_wait_and_close:
  * @fence_fd: the fence-fd to wait on and close
+ *
+ * Helper to wait on a fence-fd and then close it.
  */
 void igt_wait_and_close(int fence_fd)
 {
@@ -2419,10 +2426,11 @@ static uint64_t bitmap_get_nbits(void *bitmap, int nbits)
 }
 
 /**
- * igt_bitmap_hweight: count enabled bits in bitmap
- *
+ * igt_bitmap_hweight:
  * @bitmap: pointer to bitmap
  * @nbits: number of bits to examine
+ *
+ * Count enabled bits in bitmap.
  */
 int igt_bitmap_hweight(void *bitmap, int nbits)
 {
@@ -2437,11 +2445,12 @@ int igt_bitmap_hweight(void *bitmap, int nbits)
 }
 
 /**
- * igt_bitmap_fls: find last set bit in bitmap
- *
+ * igt_bitmap_fls:
  * @bitmap: pointer to bitmap
  * @nbits: number of bits to examine
  *
+ * Find last set bit in bitmap.
+ *
  * Bitmap version of fls.
  */
 int igt_bitmap_fls(void *bitmap, int nbits)
diff --git a/lib/igt_aux.h b/lib/igt_aux.h
index 8d7168fe7..628f5d162 100644
--- a/lib/igt_aux.h
+++ b/lib/igt_aux.h
@@ -61,7 +61,7 @@ void igt_stop_signal_helper(void);
 void igt_suspend_signal_helper(void);
 void igt_resume_signal_helper(void);
 
-void igt_fork_shrink_helper(int fd);
+void igt_fork_shrink_helper(int drm_fd);
 void igt_stop_shrink_helper(void);
 
 void igt_fork_hang_detector(int fd);
@@ -111,7 +111,7 @@ bool __igt_sigiter_continue(struct __igt_sigiter *iter, bool interrupt);
 
 /**
  * igt_for_milliseconds:
- * @time: how long to run the loop in milliseconds
+ * @t: how long to run the loop in milliseconds
  *
  * Convenience macro loop to run the provided code block in a loop until the
  * target interval has expired. Of course when an individual execution takes
diff --git a/lib/igt_configfs.c b/lib/igt_configfs.c
index 0783127dc..2303d3dc4 100644
--- a/lib/igt_configfs.c
+++ b/lib/igt_configfs.c
@@ -64,7 +64,7 @@ const char *igt_configfs_mount(void)
 }
 
 /**
- * igt_configfs_open: open configfs path
+ * igt_configfs_open:
  * @name: name of the configfs directory
  *
  * Opens the configfs directory corresponding to the name
@@ -89,7 +89,7 @@ int igt_configfs_open(const char *name)
 }
 
 /**
- * igt_configfs_create_device_group: create or reuse a device's configfs group
+ * igt_configfs_create_device_group:
  * @configfs_fd: configfs directory fd
  * @name: name of the device group
  * @preexisting: optional, may be NULL. If non-NULL, set to true when @name
@@ -127,7 +127,7 @@ int igt_configfs_create_device_group(int configfs_fd, const char *name,
 }
 
 /**
- * igt_configfs_close_device_group: close a device's configfs group
+ * igt_configfs_close_device_group:
  * @configfs_fd: configfs directory fd, as returned by igt_configfs_open()
  * @name: name of the device group
  * @device_fd: group directory fd
diff --git a/lib/igt_core.c b/lib/igt_core.c
index 7fbd7a6fb..8d3233b08 100644
--- a/lib/igt_core.c
+++ b/lib/igt_core.c
@@ -389,7 +389,9 @@ static bool stderr_needs_sentinel = false;
 static int _igt_dynamic_tests_executed = -1;
 
 /**
- * default_display_detect_timeout: Timeout for display detection, in seconds
+ * default_display_detect_timeout:
+ *
+ * Timeout for display detection, in seconds
  */
 static double default_display_detect_timeout;
 
@@ -667,12 +669,12 @@ static void _igt_log_buffer_dump(void)
 
 /**
  * igt_log_buffer_inspect:
- *
- * Provides a way to replay the internal igt log buffer for inspection.
  * @check: A user-specified handler that gets invoked for each line of
  *         the log buffer. The handler should return true to stop
  *         inspecting the rest of the buffer.
  * @data: passed as a user argument to the inspection function.
+ *
+ * Provides a way to replay the internal igt log buffer for inspection.
  */
 void igt_log_buffer_inspect(igt_buffer_log_handler_t check, void *data)
 {
@@ -2021,7 +2023,7 @@ void igt_fail(int exitcode)
 }
 
 /**
- * igt_fatal_error: Stop test execution on fatal errors
+ * igt_fatal_error:
  *
  * Stop test execution or optionally, if the IGT_REBOOT_ON_FATAL_ERROR
  * environment variable is set, reboot the machine.
@@ -3591,6 +3593,7 @@ err:
 
 /**
  * igt_system_quiet:
+ *
  * Similar to igt_system(), except redirect output to /dev/null
  *
  * Returns: The exit status of the executed process. -1 for failure.
@@ -3706,7 +3709,7 @@ int igt_pci_system_reinit(void)
 
 /**
  * igt_emit_ignore_dmesg_regex:
- * @ignore_dmesg: string regex
+ * @ignore_dmesg_regex: string regex
  *
  * Emits a string for igt_runner to ignore next dmesg warns or errors which
  * matches it.
@@ -3729,8 +3732,11 @@ void igt_emit_ignore_dmesg_regex(const char *ignore_dmesg_regex)
 }
 
 /**
- * @igt_measured_usleep: Helper to model accurate sleep time for tests
+ * igt_measured_usleep:
  * @usec: usec to sleep
+ *
+ * Helper to model accurate sleep time for tests.
+ *
  * Return: usec slept
  */
 unsigned int igt_measured_usleep(unsigned int usec)
@@ -3749,7 +3755,9 @@ unsigned int igt_measured_usleep(unsigned int usec)
 }
 
 /**
- * igt_core_get_igt_hook: To allow for using hooks from other libraries, this
+ * igt_core_get_igt_hook:
+ *
+ * To allow for using hooks from other libraries, this
  * function returns the pointer to the struct that is likely already
  * initialized.
  *
diff --git a/lib/igt_core.h b/lib/igt_core.h
index c2565729b..98fb2e68f 100644
--- a/lib/igt_core.h
+++ b/lib/igt_core.h
@@ -64,7 +64,7 @@
 
 /**
  * BUILD_BUG_ON_INVALID:
- * @expr: Expression
+ * @e: Expression
  *
  * A macro that takes an expression and generates no code. Used for
  * checking at build-time that an expression is valid code.
@@ -73,7 +73,7 @@
 
 /**
  * igt_assume:
- * @expr: Condition to test
+ * @e: Condition to test
  *
  * An assert-like macro to be used for tautologies to give hints to
  * static analysis of code. No-op if STATIC_ANALYSIS_BUILD is not
@@ -155,7 +155,7 @@ bool __igt_fixture(void);
 void __igt_fixture_complete(void);
 __noreturn void __igt_fixture_end(void);
 /**
- * igt_fixture():
+ * igt_fixture:
  *
  * Annotate global test fixture code
  *
@@ -394,7 +394,7 @@ bool igt_only_list_subtests(void);
 void __igt_subtest_group_save(int *, int *);
 void __igt_subtest_group_restore(int, int);
 /**
- * igt_subtest_group():
+ * igt_subtest_group:
  *
  * Group a set of subtests together with their common setup code
  *
@@ -420,11 +420,11 @@ void __igt_subtest_group_restore(int, int);
 
 /**
  * igt_main_args:
- * @extra_short_opts: getopt_long() compliant list with additional short options
- * @extra_long_opts: getopt_long() compliant list with additional long options
+ * @short_opts: getopt_long() compliant list with additional short options
+ * @long_opts: getopt_long() compliant list with additional long options
  * @help_str: help string for the additional options
- * @extra_opt_handler: handler for the additional options
- * @handler_data: user data given to @extra_opt_handler when invoked
+ * @opt_handler: handler for the additional options
+ * @handler_data: user data given to @opt_handler when invoked
  *
  * This is a magic control flow block used instead of a main()
  * function for tests with subtests, along with custom command line
@@ -445,7 +445,7 @@ void __igt_subtest_group_restore(int, int);
 
 
 /**
- * igt_main():
+ * igt_main:
  *
  * This is a magic control flow block used instead of a main() function for
  * tests with subtests. Open-coding the main() function is not recommended.
@@ -479,11 +479,11 @@ void igt_simple_init_parse_opts(int *argc, char **argv,
 
 /**
  * igt_simple_main_args:
- * @extra_short_opts: getopt_long() compliant list with additional short options
- * @extra_long_opts: getopt_long() compliant list with additional long options
+ * @short_opts: getopt_long() compliant list with additional short options
+ * @long_opts: getopt_long() compliant list with additional long options
  * @help_str: help string for the additional options
- * @extra_opt_handler: handler for the additional options
- * @handler_data: user data given to @extra_opt_handler when invoked
+ * @opt_handler: handler for the additional options
+ * @handler_data: user data given to @opt_handler when invoked
  *
  * This is a magic control flow block used instead of a main()
  * function for simple tests with custom command line arguments. The
@@ -504,7 +504,7 @@ void igt_simple_init_parse_opts(int *argc, char **argv,
 
 
 /**
- * igt_simple_main():
+ * igt_simple_main:
  *
  * This is a magic control flow block used instead of a main() function for
  * simple tests. Open-coding the main() function is not recommended.
@@ -562,8 +562,7 @@ __noreturn void igt_fatal_error(void);
 
 /**
  * igt_ignore_warn:
- * @expr: condition to ignore
- *
+ * @value: condition to ignore
  *
  * Stops the compiler warning about an unused return value.
  */
@@ -1561,6 +1560,7 @@ void igt_srandom(void);
 /**
  * igt_trace:
  * @format: printf-style format string with optional args
+ * @...: format string and optional arguments
  *
  * Writes a message into the kernel trace log.
  */
@@ -1570,6 +1570,7 @@ void igt_trace(const char *format, ...);
 /**
  * igt_kmsg:
  * @format: printf-style format string with optional args
+ * @...: format string and optional arguments
  *
  * Writes a message into the kernel log file (/dev/kmsg).
  */
@@ -1635,6 +1636,7 @@ void igt_kmsg(const char *format, ...);
 
 /**
  * igt_pci_system_init:
+ *
  * IGT wrapper around pci_system_init()
  *
  * Runs pci_system_init() and installs igt_pci_system_cleanup() as IGT exit handler when
@@ -1664,7 +1666,8 @@ int igt_pci_system_init(void);
 int igt_pci_system_reinit(void);
 
 /**
- * igt_pci_system_cleanup():
+ * igt_pci_system_cleanup:
+ *
  * IGT wrapper around pci_system_cleanup()
  *
  * Runs pci_system_cleanup() if igt_pci_system_init() was successfully called
diff --git a/lib/igt_dir.c b/lib/igt_dir.c
index 08e93adbc..e9e0bc7e6 100644
--- a/lib/igt_dir.c
+++ b/lib/igt_dir.c
@@ -62,11 +62,13 @@
  */
 
 /**
- * igt_dir_get_fd_path: Get the path of a file descriptor
+ * igt_dir_get_fd_path:
  * @fd: file descriptor to get the path for
  * @path: buffer to store the path
  * @path_len: length of the buffer
  *
+ * Get the path of a file descriptor.
+ *
  * Returns: 0 on success, a negative error code on failure
  */
 int igt_dir_get_fd_path(int fd, char *path, size_t path_len)
@@ -85,11 +87,12 @@ int igt_dir_get_fd_path(int fd, char *path, size_t path_len)
 }
 
 /**
- * igt_dir_callback_read_discard: Default callback function for reading and
- *				  discarding file contents
+ * igt_dir_callback_read_discard:
  * @filename: Path to the file
  * @callback_data: Optional pointer to user-defined data passed to the callback
  *
+ * Default callback function for reading and discarding file contents.
+ *
  * Returns: 0 on success, a negative error code on failure
  */
 int igt_dir_callback_read_discard(const char *filename,
@@ -121,9 +124,11 @@ int igt_dir_callback_read_discard(const char *filename,
 }
 
 /**
- * igt_dir_create: Create a new igt_dir_t struct
+ * igt_dir_create:
  * @dirfd: file descriptor of the root directory
  *
+ * Create a new igt_dir_t struct.
+ *
  * Returns: Pointer to the new igt_dir_t struct, or NULL on failure
  */
 igt_dir_t *igt_dir_create(int dirfd)
@@ -228,10 +233,12 @@ static int _igt_dir_scan_dirfd(igt_dir_t *config, int scan_maxdepth,
 }
 
 /**
- * igt_dir_scan_dirfd: Perform a directory scan based on config.
+ * igt_dir_scan_dirfd:
  * @config: Pointer to the igt_dir struct
  * @scan_maxdepth: Maximum depth to scan the directory. -1 means no limit
  *
+ * Perform a directory scan based on config.
+ *
  * Returns: 0 on success, a negative error code on failure
  */
 int igt_dir_scan_dirfd(igt_dir_t *config, int scan_maxdepth)
@@ -256,11 +263,13 @@ int igt_dir_scan_dirfd(igt_dir_t *config, int scan_maxdepth)
 }
 
 /**
- * igt_dir_process_files: Process files in the directory
+ * igt_dir_process_files:
  * @config: Pointer to the igt_dir struct
  * @callback: Callback function to process each file
  * @callback_data: Optional pointer to user-defined data passed to the callback
  *
+ * Process files in the directory.
+ *
  * Returns: 0 on success, a negative error code on failure
  */
 int igt_dir_process_files(igt_dir_t *config,
@@ -295,9 +304,11 @@ int igt_dir_process_files(igt_dir_t *config,
 }
 
 /**
- * igt_dir_destroy: Destroy the igt_dir struct
+ * igt_dir_destroy:
  * @config: Pointer to the igt_dir struct
  *
+ * Destroy the igt_dir struct.
+ *
  * Returns: 0 on success, a negative error code on failure
  */
 void igt_dir_destroy(igt_dir_t *config)
@@ -317,12 +328,12 @@ void igt_dir_destroy(igt_dir_t *config)
 }
 
 /**
- * igt_dir_process_files_simple: Process files in the directory using the
- *				 default callback to read and discard file
- *				 contents.
- *
+ * igt_dir_process_files_simple:
  * @dirfd: file descriptor of the root directory
  *
+ * Process files in the directory using the default callback to read
+ * and discard file contents.
+ *
  * Returns: 0 on success, a negative error code on failure
  */
 int igt_dir_process_files_simple(int dirfd)
diff --git a/lib/igt_dir.h b/lib/igt_dir.h
index 5e36d8af8..31a0042c3 100644
--- a/lib/igt_dir.h
+++ b/lib/igt_dir.h
@@ -21,11 +21,13 @@ typedef int (*igt_dir_file_callback)(const char *filename,
 				     void *callback_data);
 
 /**
- * igt_dir_file_list_t: List of files with a relative path
+ * igt_dir_file_list_t:
  * @relative_path: path to a file, relative to the root directory
  * @match: a boolean used to filter the list of files. When match=true the
  *	   file is processed, otherwise it is skipped
  * @link: list head for linking files in the list
+ *
+ * List of files with a relative path.
  */
 typedef struct {
 	char *relative_path;
@@ -34,13 +36,15 @@ typedef struct {
 } igt_dir_file_list_t;
 
 /**
- * igt_dir_t: Main struct for igt_dir
+ * igt_dir_t:
  * @dirfd: file descriptor of the root directory
  * @root_path: string of the root path, for example:
  *	       /sys/kernel/debug/dri/0000:00:02.0/
  * @file_list_head: head of the list of files
  * @callback: Callback function for file operations. If NULL, defaults
  *	      to reading and discarding file contents
+ *
+ * Main struct for igt_dir.
  */
 typedef struct {
 	int dirfd;
diff --git a/lib/igt_facts.c b/lib/igt_facts.c
index 47a2c98a5..859f6f5ec 100644
--- a/lib/igt_facts.c
+++ b/lib/igt_facts.c
@@ -433,7 +433,7 @@ static void igt_facts_scan_pci_gpus(const char *last_test)
 			codename ? codename : "",
 			model ? model : "");
 
-		/**
+		/*
 		 * Loading and unloading the kmod may change the human
 		 * readeable string in value. Do not change value if the
 		 * pci id is the same.
diff --git a/lib/igt_fs.c b/lib/igt_fs.c
index 8f4d17546..bf1607c45 100644
--- a/lib/igt_fs.c
+++ b/lib/igt_fs.c
@@ -42,7 +42,7 @@
  * igt_readn:
  * @fd: the file descriptor
  * @buf: buffer where the contents will be stored, allocated by the caller
- * @size: size of the buffer
+ * @len: size of the buffer
  *
  * Read from fd into provided buffer until the buffer is full or EOF
  *
@@ -97,7 +97,7 @@ ssize_t igt_writen(int fd, const char *buf, size_t len)
 }
 
 /**
- * igt_fs_create_dir: creates and opens directory
+ * igt_fs_create_dir:
  * @fd: file descriptor of parent directory
  * @name: name of the directory to create
  * @mode: permissions for the directory
@@ -124,7 +124,7 @@ int igt_fs_create_dir(int fd, const char *name, mode_t mode)
 }
 
 /**
- * igt_fs_remove_directory: removes directory
+ * igt_fs_remove_directory:
  * @fd: fd of parent directory
  * @name: name of directory to remove
  *
diff --git a/lib/igt_kmod.c b/lib/igt_kmod.c
index 76680fca5..cfeefc02b 100644
--- a/lib/igt_kmod.c
+++ b/lib/igt_kmod.c
@@ -417,9 +417,9 @@ out:
 }
 
 /**
+ * igt_kmod_list_loaded:
  *
- * igt_kmod_list_loaded: List all modules currently loaded.
- *
+ * List all modules currently loaded.
  */
 void
 igt_kmod_list_loaded(void)
@@ -473,6 +473,7 @@ static void *strdup_realloc(char *origptr, const char *strdata)
 /**
  * igt_intel_driver_load:
  * @opts: options to pass to Intel driver
+ * @driver: The name of the module
  *
  * Loads an Intel driver and its dependencies.
  *
@@ -652,10 +653,12 @@ static char *kmod_pci_driver_from_module_alloc(const char *mod_name)
 }
 
 /**
- * igt_kmod_unbind: Unbind driver from devices. Currently supports only PCI bus
+ * igt_kmod_unbind:
  * @mod_name: name of the module to unbind
  * @pci_device: if provided, unbind only this device, otherwise unbind all devices
  *
+ * Unbind driver from devices. Currently supports only PCI bus.
+ *
  * Deprecated: bind/unbind is a driver operation. Prefer using:
  *   - igt_pci_driver_unbind()/igt_pci_driver_unbind_all()
  *   - igt_pci_device_unbind()
@@ -690,10 +693,12 @@ int igt_kmod_unbind(const char *mod_name, const char *pci_device)
 }
 
 /**
- * igt_kmod_bind: Bind driver to device
+ * igt_kmod_bind:
  * @mod_name: name of the module to rebind
  * @pci_device: device to bind
  *
+ * Bind driver to device.
+ *
  * Module should already be loaded
  *
  * Deprecated: prefer igt_pci_driver_bind().
@@ -714,9 +719,11 @@ int igt_kmod_bind(const char *mod_name, const char *pci_device)
 }
 
 /**
- * igt_kmod_rebind: Unbind driver from devices and bind it again
+ * igt_kmod_rebind:
  * @mod_name: name of the module to rebind
  * @pci_device: device to rebind to
+ *
+ * Unbind driver from devices and bind it again.
  */
 int igt_kmod_rebind(const char *mod_name, const char *pci_device)
 {
@@ -726,6 +733,7 @@ int igt_kmod_rebind(const char *mod_name, const char *pci_device)
 
 /**
  * igt_intel_driver_unload:
+ * @driver: The name of the module
  *
  * Unloads an Intel driver and its dependencies.
  */
diff --git a/lib/igt_kmod.h b/lib/igt_kmod.h
index f6c17ff73..c32690022 100644
--- a/lib/igt_kmod.h
+++ b/lib/igt_kmod.h
@@ -49,8 +49,8 @@ __attribute__((nonnull)) int igt_kmod_bind(const char *mod_name,
 __attribute__((nonnull)) int igt_kmod_rebind(const char *mod_name,
 					     const char *pci_device);
 
-int igt_audio_driver_unload(char **whom);
-int igt_audio_driver_load(char **whom);
+int igt_audio_driver_unload(char **who);
+int igt_audio_driver_load(char **who);
 
 int igt_intel_driver_load(const char *opts, const char *driver);
 int igt_intel_driver_unload(const char *driver);
@@ -82,7 +82,7 @@ int igt_xe_driver_unload(void);
 int igt_amdgpu_driver_load(const char *opts);
 int igt_amdgpu_driver_unload(void);
 
-void igt_kunit(const char *module_name, const char *name, const char *opts);
+void igt_kunit(const char *module_name, const char *suite, const char *opts);
 
 void igt_kselftests(const char *module_name,
 		    const char *module_options,
diff --git a/lib/igt_pm.c b/lib/igt_pm.c
index f4d5d5c7b..4a60e1e87 100644
--- a/lib/igt_pm.c
+++ b/lib/igt_pm.c
@@ -1375,7 +1375,6 @@ static void igt_pm_print_pci_dev_runtime_status(struct pci_device *pci_dev)
 
 /**
  * igt_pm_print_pci_card_runtime_status:
- * @pci_dev: Root port PCI device struct
  *
  * Prints runtime suspend status for all PCI endpoints devices for a given
  * root port.
@@ -2013,7 +2012,7 @@ bool igt_support_dc6(int debugfs_fd)
 }
 
 /**
- * igt_get_dc6_counter: Locate DC6 counter string in debugfs buffer
+ * igt_get_dc6_counter:
  * @buf: Buffer containing i915_dmc_info debugfs output
  *
  * Searches for DC6 counter information in the DMC info buffer.
diff --git a/lib/igt_pm.h b/lib/igt_pm.h
index 3d857080a..430bcd611 100644
--- a/lib/igt_pm.h
+++ b/lib/igt_pm.h
@@ -92,7 +92,7 @@ igt_pm_get_acpi_real_d_state(struct pci_device *pci_dev);
 int igt_pm_get_autosuspend_delay(struct pci_device *pci_dev);
 void igt_pm_set_autosuspend_delay(struct pci_device *pci_dev, int delay_ms);
 void igt_pm_enable_pci_card_runtime_pm(struct pci_device *root,
-				       struct pci_device *i915);
+				       struct pci_device *gfx);
 void igt_pm_get_d3cold_allowed(const char *pci_slot_name, uint32_t *value);
 void igt_pm_set_d3cold_allowed(const char *pci_slot_name, uint32_t value);
 void igt_pm_setup_pci_card_runtime_pm(struct pci_device *pci_dev);
diff --git a/lib/igt_sysrq.c b/lib/igt_sysrq.c
index 3bda321f7..db099f4f9 100644
--- a/lib/igt_sysrq.c
+++ b/lib/igt_sysrq.c
@@ -8,7 +8,7 @@
 #include "igt_sysrq.h"
 
 /**
- * igt_sysrq_reboot: Reboots the machine
+ * igt_sysrq_reboot:
  *
  * Syncs filesystems and immediately reboots the machine.
  */
-- 
2.53.0

