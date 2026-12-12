Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555B3606A31D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdVkS2sB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A30F10EFFB;
	Sat, 12 Dec 2026 18:18:49 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A54E610E04A
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:11 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so8791775e9.1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098470; x=1797703270; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2B5Kb331Z+NNH2bvopTKzQIEARugsETLUBg3NwjQOzg=;
 b=pdVkS2sBB5l0QLz1lXD221+OSQ3hI79AZ4pT2bNcBQxXan08xZCznIqRBXk2TDibWG
 oUPzjxuR38yVqNEl+/2TrYCZKZTpgy/9HhbAIYVqEqavJdBNHQjewH5PDjnXEqrvkgAq
 +k1lDWj1UyPne8iul5h8tpHmUNJDBKn2TISrOwWGAThrl56WRnwKSAY8alsG0UVC6ie1
 kSyAkj+dj2YuZpgtTevoRyutbilTn/XqaE+ZsxO7BixWZTyr6+GwwglvQDIMOPr9znaK
 /8+aUVWsUARpZRN06M9rygBAhdA66UNsWtjmsrrgzc0V19g8cBq1yqyaSd0LnSA4sHLi
 hnfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098470; x=1797703270;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2B5Kb331Z+NNH2bvopTKzQIEARugsETLUBg3NwjQOzg=;
 b=pRZ7jKHVeH+1iPqjsQndy2wZkLQ8+EbcqVcjHD5ogF7GgLO2UcpJxPg7ZlDUTiFdIT
 li+69p7phS7v7TIWMBqrFqgFr2byrfaszgbEc4oyy/hvpw5LDI9XANwq7BNEJlkdFKz9
 rTG5J0/Utv4xzpvYhescNXs3o8Zu65hTQVEmfxvYnHNkQ+txMDCKc+vW0JfME9q3sXpf
 sWWszZ6RqpzDxDuWwgYMKx8pWGnYY5hN2U0NgP4dDFK7uWeqYThRTtabPuqsfzX19nO0
 7zfCRrrbhzV9XsNZI3AIT3Zoh96DQ0yTPPizAs7tLH/sXGXTZ+XDRBEZ3tDw7Xlvee8S
 jhfA==
X-Gm-Message-State: APuU4Z9F+UKLwcPQwUrtjVaoM3gOv15OAkSonp9iH8VfsJWp8o4WhDi2
 hNKrC1tR3tu6fsMMJc6er1J2b2bE+qevVESwRufF4SVZxpLPZxSiJ5ThZJfJlwX0ga0=
X-Gm-Gg: AZFdTZfyq3QSHtSbcx5Ft+rbJk+ku6YCk1Og6psyvFJpmbmv7Vu535ST4PvOVO0UsJN
 S1cUo7v07L37DKTxs8E9Am5mzuQlhw1PmBlSqnEaUCGr8WFqdGl2j8JN38NUVpIDNk5qbfvw+sp
 hY/p6JQPmE921ULQ+gdX3DmST2+tteGGxrYOpCwr93Gx6WujBVncLEimBL85mJgvFPgtGzUsEI6
 thzXscXnl5Mb2iV4ES+rzW9GpjnG/cGy6axKmN0ZpiNpwRUr4tC2T9ZwBEIR6/5XbQhUiowKDL6
 jfiALA1ll9n5RhMZFjbKgMkPGoVk4Qedn7dwAYh6/t3HzPvb5Tisl/i0OAsrzWMT/wz2BcS0xLU
 LLvqEyJTQYXOruaXk0LwlPKgtGF1JLex5qZXaanj4xoJYE34gbANrqlJYrA2cfOvC9QW9lzILJ8
 yCpxUPkptHbZFJjq5WDiFgergxHqlst4F5XmaQHLKqqAoKEsqlDyyhzkAn6wPC26X55s7hClGaR
 D/Vx2i0LWwcmJzzFJdWHQAO2VXQJS3Sb6kSjtVz9heHkddvId4z5Nv/d4tymjWyak9rWhkmuevn
 1xXzAakhFkokckiXU8Mv6G4gwBzkZBTUt8a/t6WqjgsR8oC+vvsiTm5RB0J9HE7vhvEQlKxgCyE
 QhBYSrxIHiKGhjg==
X-Received: by 2002:a05:600d:82d0:b0:4bc:29f5:f2d3 with SMTP id
 5b1f17b1804b1-4bc34d3da80mr48009205e9.11.1797098469892; 
 Sat, 12 Dec 2026 10:01:09 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:09 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 18/20] lib: Convert device and misc helper doc comments
 to gtk-doc format
Date: Sat, 12 Dec 2026 17:59:49 +0000
Message-ID: <20261212175952.61212-19-lmamrikishvili01@gmail.com>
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

Some doc comments in igt_device, igt_device_scan, igt_drm_fdinfo,
igt_drm_ras_nl, igt_halffloat, igt_perf, igt_platform_filter and
igt_sysfs_choice use the "name: text", "name() - text" or
"struct name - text" layout, have a stray "@" before the name, or have
no symbol line at all. gtk-doc can't parse these and reports "Symbol
name not found at the start of the comment block" for most of them.
Convert them to the gtk-doc layout: symbol line, parameters or fields,
description, then Returns. Drop short descriptions that only repeat the
long description.

The blocks in igt_sysfs_choice.c gave no warning, but gtk-doc took the
first line that looks like a symbol name as the symbol, which was
"Returns:" in each of them, so none of these functions were documented.

While at it:
- igt_drm_ras_nl_context, platform_filter_ops: move the inline field
  comments into the struct doc block
- skip_source, platform_skip_entry: add the value and field lines,
  using the text of the comment next to them
- __igt_devices_scan(): the block documents the static helper, which is
  the one that takes the parameter, so name it in the symbol line and
  rename the stale @force to @limit_attrs
- igt_device_filter_add(): rename the prototype parameter in
  igt_device_scan.h (filter -> filters) to match igt_device_scan.c, and
  add the missing colon after "Returns"
- _float_to_half(), _half_to_float(): add the symbol line

No functional changes. This removes all "Symbol name not found" warnings
for these files from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/igt_device.c          |  5 ++--
 lib/igt_device_scan.c     | 35 +++++++++++++-------------
 lib/igt_device_scan.h     |  2 +-
 lib/igt_drm_fdinfo.h      | 14 +++++------
 lib/igt_drm_ras_nl.h      | 49 +++++++++++++-----------------------
 lib/igt_halffloat.c       |  6 +++++
 lib/igt_perf.c            |  5 +++-
 lib/igt_platform_filter.h | 52 ++++++++++++++++++++++-----------------
 lib/igt_sysfs_choice.c    | 16 ++++++------
 lib/igt_sysfs_choice.h    |  2 +-
 10 files changed, 91 insertions(+), 95 deletions(-)

diff --git a/lib/igt_device.c b/lib/igt_device.c
index c617a98bc..841dbf6b2 100644
--- a/lib/igt_device.c
+++ b/lib/igt_device.c
@@ -54,7 +54,7 @@ static void show_clients(int fd)
 }
 
 /**
- * igt_device_set_master: Set the device fd to be DRM master
+ * igt_device_set_master:
  * @fd: the device
  *
  * Tell the kernel to make this device fd become DRM master or skip the test.
@@ -84,7 +84,7 @@ int __igt_device_drop_master(int fd)
 }
 
 /**
- * igt_device_drop_master: Drop DRM master
+ * igt_device_drop_master:
  * @fd: the device
  *
  * Tell the kernel we no longer want this device fd to be the DRM master;
@@ -244,7 +244,6 @@ struct pci_device *__igt_device_get_pci_device(int fd, unsigned int vf_id)
 
 /**
  * igt_device_get_pci_device:
- *
  * @fd: the device
  *
  * Looks up the main graphics pci device using libpciaccess.
diff --git a/lib/igt_device_scan.c b/lib/igt_device_scan.c
index decf19646..13b8d9c61 100644
--- a/lib/igt_device_scan.c
+++ b/lib/igt_device_scan.c
@@ -880,7 +880,7 @@ bool igt_device_find_first_i915_discrete_card(struct igt_device_card *card)
 }
 
 /**
- * igt_device_find_first_xe_discrete_card
+ * igt_device_find_first_xe_discrete_card:
  * @card: pointer to igt_device_card structure
  *
  * Iterate over all igt_devices array and find first xe discrete card.
@@ -903,7 +903,7 @@ bool igt_device_find_integrated_card(struct igt_device_card *card)
 }
 
 /**
- * igt_device_find_xe_integrated_card
+ * igt_device_find_xe_integrated_card:
  * @card: pointer to igt_device_card structure
  *
  * Iterate over all igt_devices array and find first xe integrated card.
@@ -1268,12 +1268,11 @@ void igt_devices_free(void)
 }
 
 /**
- * igt_devices_scan
- * @force: enforce scanning devices
+ * __igt_devices_scan:
+ * @limit_attrs: enforce scanning devices
  *
  * Function scans udev in search of gpu devices.
  */
-
 static void __igt_devices_scan(bool limit_attrs)
 {
 	if (igt_devs.devs_scanned)
@@ -1523,7 +1522,7 @@ static struct print_func {
 };
 
 /**
- * igt_devices_print
+ * igt_devices_print:
  * @fmt: Print format as specified by struct igt_devices_print_format
  *
  * Function can be used by external tool to print device array in simple
@@ -1536,7 +1535,7 @@ void igt_devices_print(const struct igt_devices_print_format *fmt)
 }
 
 /**
- * igt_devices_print_vendors
+ * igt_devices_print_vendors:
  *
  * Print pci id -> vendor mappings. Vendor names printed by this function
  * can be used for filters like pci which allows passing vendor - like
@@ -1996,7 +1995,7 @@ static struct filter_class *get_filter_class(const char *class_name, const struc
 }
 
 /**
- * @igt_device_print_filter_types
+ * igt_device_print_filter_types:
  *
  * Print all filters syntax for device selection.
  */
@@ -2022,7 +2021,7 @@ struct device_filter {
 static IGT_LIST_HEAD(device_filters);
 
 /**
- * igt_device_filter_count
+ * igt_device_filter_count:
  *
  * Returns number of filters collected in the filter list.
  */
@@ -2061,7 +2060,7 @@ static bool is_filter_valid(const char *fstr)
 #define MAX_PCI_CARDS 64
 
 /**
- * igt_device_filter_add
+ * igt_device_filter_add:
  * @filters: filter(s) to be stored in filter array
  *
  * Function allows passing single or more filters within one string. This is
@@ -2069,7 +2068,7 @@ static bool is_filter_valid(const char *fstr)
  * be single string). So if @filter contains semicolon ';' it treats
  * each part as separate filter and adds to the filter array.
  *
- * Returns number of filters added to filter array. Can be greater than
+ * Returns: number of filters added to filter array. Can be greater than
  * 1 if @filters contains more than one filter separated by semicolon.
  */
 int igt_device_filter_add(const char *filters)
@@ -2128,7 +2127,7 @@ int igt_device_filter_add(const char *filters)
 }
 
 /**
- * igt_device_filter_free_all
+ * igt_device_filter_free_all:
  *
  * Free all filters within array.
  */
@@ -2143,7 +2142,7 @@ void igt_device_filter_free_all(void)
 }
 
 /**
- * igt_device_filter_get
+ * igt_device_filter_get:
  * @num: Number of filter from filter array
  *
  * Returns filter string or NULL if @num is out of range of filter array.
@@ -2168,7 +2167,7 @@ const char *igt_device_filter_get(int num)
 }
 
 /**
- * igt_device_filter_pci
+ * igt_device_filter_pci:
  *
  * Filter devices to PCI only.
  *
@@ -2257,7 +2256,7 @@ static bool __igt_device_card_match(const char *filter,
 }
 
 /**
- * igt_device_card_match
+ * igt_device_card_match:
  * @filter: filter string
  * @card: pointer to igt_device_card struct
  *
@@ -2273,7 +2272,7 @@ bool igt_device_card_match(const char *filter, struct igt_device_card *card)
 }
 
 /**
- * igt_device_card_match_pci
+ * igt_device_card_match_pci:
  * @filter: filter string
  * @card: pointer to igt_device_card struct
  *
@@ -2311,7 +2310,7 @@ bool igt_device_find_card_by_sysname(const char *sysname,
 }
 
 /**
- * igt_device_card_match_all
+ * igt_device_card_match_all:
  * @filter: filter string.
  * @card: double pointer to igt_device_card structure, containing
  * an array of igt_device_card structures upon successful return.
@@ -2359,7 +2358,7 @@ int igt_device_card_match_all(const char *filter, struct igt_device_card **card)
 }
 
 /**
- * igt_device_get_pretty_name
+ * igt_device_get_pretty_name:
  * @card: pointer to igt_device_card struct
  *
  * For card function returns allocated string having pretty name
diff --git a/lib/igt_device_scan.h b/lib/igt_device_scan.h
index ac75fea8c..1481aa4a3 100644
--- a/lib/igt_device_scan.h
+++ b/lib/igt_device_scan.h
@@ -79,7 +79,7 @@ void igt_devices_free(void);
  */
 
 int igt_device_filter_count(void);
-int igt_device_filter_add(const char *filter);
+int igt_device_filter_add(const char *filters);
 void igt_device_filter_free_all(void);
 const char *igt_device_filter_get(int num);
 
diff --git a/lib/igt_drm_fdinfo.h b/lib/igt_drm_fdinfo.h
index 168b3c44c..50424e59b 100644
--- a/lib/igt_drm_fdinfo.h
+++ b/lib/igt_drm_fdinfo.h
@@ -74,10 +74,7 @@ struct drm_client_fdinfo {
 };
 
 /**
- * igt_parse_drm_fdinfo: Parse the drm fdinfo file for this process
- *
- * Parse /proc/self/fdinfo/<drm_fd> collecting all key-values
- *
+ * igt_parse_drm_fdinfo:
  * @drm_fd: DRM file descriptor
  * @info: Structure to populate with read data. Must be zeroed.
  * @name_map: Optional array of strings representing engine names
@@ -85,6 +82,8 @@ struct drm_client_fdinfo {
  * @region_map: Optional array of strings representing memory regions
  * @region_entries: Number of strings in the region map
  *
+ * Parse /proc/self/fdinfo/<drm_fd> collecting all key-values
+ *
  * Returns the number of valid drm fdinfo keys found or zero if not all
  * mandatory keys were present or no engines found.
  */
@@ -94,10 +93,7 @@ igt_parse_drm_fdinfo(int drm_fd, struct drm_client_fdinfo *info,
 		     const char **region_map, unsigned int region_entries);
 
 /**
- * __igt_parse_drm_fdinfo: Parse the drm fdinfo file for a process
- *
- * Parse /proc/<pid>/fdinfo/<fd> collecting all key-values.
- *
+ * __igt_parse_drm_fdinfo:
  * @dir: File descriptor pointing to /proc/<pid>/fdinfo directory
  * @fd: String representation of the file descriptor number (<fd>) to parse.
  * @info: Structure to populate with read data. Must be zeroed.
@@ -106,6 +102,8 @@ igt_parse_drm_fdinfo(int drm_fd, struct drm_client_fdinfo *info,
  * @region_map: Optional array of strings representing memory regions
  * @region_entries: Number of strings in the region map
  *
+ * Parse /proc/<pid>/fdinfo/<fd> collecting all key-values.
+ *
  * Returns the number of valid drm fdinfo keys found or zero if not all
  * mandatory keys were present or no engines found.
  */
diff --git a/lib/igt_drm_ras_nl.h b/lib/igt_drm_ras_nl.h
index 46d31599d..dfb711692 100644
--- a/lib/igt_drm_ras_nl.h
+++ b/lib/igt_drm_ras_nl.h
@@ -10,57 +10,42 @@
 #include <drm-uapi/xe_drm.h>
 
 /**
- * struct igt_drm_ras_nl_context - DRM RAS generic netlink context
+ * igt_drm_ras_nl_context:
+ * @sock: Netlink socket used for the exchange
+ * @node_id: DRM RAS node ID to query the error counters
+ * @error_id: RAS error ID to query the error counter
+ * @error_value: Error counter value returned by the kernel
+ * @last_nl_error: Last netlink error reported by the kernel
+ * @cmd_done: Set when the command exchange has completed
+ * @reply_received: Set when the command reply has been received
+ * @ack_received: Set when the command ACK has been received
+ * @response_required: Set when a reply is expected before @cmd_done
+ * @family_id: Generic netlink family ID
+ * @error_threshold: Error threshold value to query/set
+ * @event_node_id: RAS node ID reported by an error-report event
+ * @event_error_id: RAS error ID reported by an error-report event
+ * @event_error_value: Error counter value reported by an error-report event
+ * @event_received: Set when a matching error-report event has been received
+ * @subscribed_grp_id: Multicast group ID currently subscribed to, or -1 if none
  *
  * Holds the state for a DRM RAS generic netlink request/response exchange.
  */
 struct igt_drm_ras_nl_context {
-	/** @sock: Netlink socket used for the exchange */
 	struct nl_sock *sock;
-
-	/** @node_id: DRM RAS node ID to query the error counters */
 	uint32_t node_id;
-
-	/** @error_id: RAS error ID to query the error counter */
 	uint32_t error_id;
-
-	/** @error_value: Error counter value returned by the kernel */
 	uint32_t error_value;
-
-	/** @last_nl_error: Last netlink error reported by the kernel */
 	int last_nl_error;
-
-	/** @cmd_done: Set when the command exchange has completed */
 	bool cmd_done;
-
-	/** @reply_received: Set when the command reply has been received */
 	bool reply_received;
-
-	/** @ack_received: Set when the command ACK has been received */
 	bool ack_received;
-
-	/** @response_required: Set when a reply is expected before @cmd_done */
 	bool response_required;
-
-	/** @family_id: Generic netlink family ID */
 	int family_id;
-
-	/** @error_threshold: Error threshold value to query/set */
 	uint32_t error_threshold;
-
-	/** @event_node_id: RAS node ID reported by an error-report event */
 	uint32_t event_node_id;
-
-	/** @event_error_id: RAS error ID reported by an error-report event */
 	uint32_t event_error_id;
-
-	/** @event_error_value: Error counter value reported by an error-report event */
 	uint32_t event_error_value;
-
-	/** @event_received: Set when a matching error-report event has been received */
 	bool event_received;
-
-	/** @subscribed_grp_id: Multicast group ID currently subscribed to, or -1 if none */
 	int subscribed_grp_id;
 };
 
diff --git a/lib/igt_halffloat.c b/lib/igt_halffloat.c
index 560952d20..1098f64cb 100644
--- a/lib/igt_halffloat.c
+++ b/lib/igt_halffloat.c
@@ -31,6 +31,9 @@
 typedef union { float f; int32_t i; uint32_t u; } fi_type;
 
 /**
+ * _float_to_half:
+ * @val: 4-byte float
+ *
  * Convert a 4-byte float to a 2-byte half float.
  *
  * Not all float32 values can be represented exactly as a float16 value. We
@@ -117,6 +120,9 @@ static inline uint16_t _float_to_half(float val)
 }
 
 /**
+ * _half_to_float:
+ * @val: 2-byte half float
+ *
  * Convert a 2-byte half float to a 4-byte float.
  * Based on code from:
  * http://www.opengl.org/discussion_boards/ubb/Forum3/HTML/008786.html
diff --git a/lib/igt_perf.c b/lib/igt_perf.c
index fe60241a4..f5717702b 100644
--- a/lib/igt_perf.c
+++ b/lib/igt_perf.c
@@ -94,11 +94,13 @@ const char *xe_perf_device(int xe, char *buf, int buflen)
 }
 
 /**
- * perf_event_format: Returns the shift for format param
+ * perf_event_format:
  * @device: PMU device
  * @param: Parameter for which you need the format
  * @shift: bit shift
  *
+ * Returns the shift for format param.
+ *
  * Returns: 0 on success or negative error code
  */
 int perf_event_format(const char *device, const char *param, uint32_t *shift)
@@ -134,6 +136,7 @@ int perf_event_format(const char *device, const char *param, uint32_t *shift)
  * @device: Device string in driver:pci format
  * @event: The event name
  * @config: Pointer to the config
+ *
  * Returns: 0 for success, negative value on error
  */
 int perf_event_config(const char *device, const char *event, uint64_t *config)
diff --git a/lib/igt_platform_filter.h b/lib/igt_platform_filter.h
index e692df5d2..e314c1f7b 100644
--- a/lib/igt_platform_filter.h
+++ b/lib/igt_platform_filter.h
@@ -55,53 +55,59 @@
 #define MAX_PLATFORM_RANGES 4
 
 /**
- * enum skip_source - Source of skip rule
+ * skip_source:
+ * @SKIP_SOURCE_BUILTIN: From vendor built-in array
+ * @SKIP_SOURCE_CONFIG: From /etc/igt/platform_skip.conf
+ * @SKIP_SOURCE_ENV: From IGT_PLATFORM_SKIP_CONFIG
+ * @SKIP_SOURCE_NONE: Not skipped
+ *
+ * Source of skip rule
  */
 enum skip_source {
-	SKIP_SOURCE_BUILTIN,    /* From vendor built-in array */
-	SKIP_SOURCE_CONFIG,     /* From /etc/igt/platform_skip.conf */
-	SKIP_SOURCE_ENV,        /* From IGT_PLATFORM_SKIP_CONFIG */
-	SKIP_SOURCE_NONE,       /* Not skipped */
+	SKIP_SOURCE_BUILTIN,
+	SKIP_SOURCE_CONFIG,
+	SKIP_SOURCE_ENV,
+	SKIP_SOURCE_NONE,
 };
 
 /**
- * struct platform_skip_entry - Generic skip rule entry
+ * platform_skip_entry:
+ * @test_name: Test binary name or "*" for all
+ * @subtest_glob: Subtest pattern (fnmatch) or "*"
+ * @reason: Human-readable reason (required)
+ * @platform_data: Vendor-specific platform matching data
  *
  * Generic structure for skip rules. Vendor-specific data is stored
  * in platform_data field and interpreted by vendor callbacks.
  */
 struct platform_skip_entry {
-	const char *test_name;          /* Test binary name or "*" for all */
-	const char *subtest_glob;       /* Subtest pattern (fnmatch) or "*" */
-	const char *reason;             /* Human-readable reason (required) */
-	void *platform_data;            /* Vendor-specific platform matching data */
+	const char *test_name;
+	const char *subtest_glob;
+	const char *reason;
+	void *platform_data;
 };
 
 /**
- * struct platform_filter_ops - Vendor-specific operations
+ * platform_filter_ops:
+ * @name: Vendor name (e.g., "amd", "intel")
+ * @get_platform_name: Get current platform name
+ * @match_platform: Check if skip entry matches current platform
+ * @parse_platform_config: Parse platform string from config file
+ * @get_builtin_rules: Get vendor-specific built-in skip rules
+ * @dump_platform_data: Dump platform_data for debugging (optional)
+ *
+ * Vendor-specific operations.
  *
  * Callback structure that vendors implement to provide platform-specific
  * filtering logic. This allows the core filtering framework to remain
  * vendor-agnostic.
  */
 struct platform_filter_ops {
-	/** @name: Vendor name (e.g., "amd", "intel") */
-
 	const char *name;
-
-	/** @get_platform_name: Get current platform name */
 	const char *(*get_platform_name)(const void *platform_info);
-
-	/** @match_platform: Check if skip entry matches current platform */
 	bool (*match_platform)(const void *platform_info, const void *platform_data);
-
-	/** @parse_platform_config: Parse platform string from config file */
 	bool (*parse_platform_config)(const char *platform_str, void **platform_data_out);
-
-	/** @get_builtin_rules: Get vendor-specific built-in skip rules */
 	const struct platform_skip_entry *(*get_builtin_rules)(int *count_out);
-
-	/** @dump_platform_data: Dump platform_data for debugging (optional) */
 	void (*dump_platform_data)(const void *platform_data);
 };
 
diff --git a/lib/igt_sysfs_choice.c b/lib/igt_sysfs_choice.c
index 5ce2a2b70..94eabb136 100644
--- a/lib/igt_sysfs_choice.c
+++ b/lib/igt_sysfs_choice.c
@@ -12,7 +12,7 @@
 #define IGT_SYSFS_CHOICE_MAX_TOKENS 16
 
 /**
- * igt_sysfs_choice_parse() - parse sysfs enumerated choice buffer
+ * igt_sysfs_choice_parse:
  * @buf: NUL-terminated buffer with sysfs contents
  * @choice: output descriptor, must be non-NULL (can be zeroed)
  *
@@ -136,7 +136,7 @@ int igt_sysfs_choice_parse(const char *buf, struct igt_sysfs_choice *choice)
 }
 
 /**
- * igt_sysfs_choice_read() - read and parse a sysfs enumerated choice attribute
+ * igt_sysfs_choice_read:
  * @dirfd: directory file descriptor of the sysfs node
  * @attr: attribute name relative to @dirfd
  * @choice: output descriptor, must be non-NULL
@@ -163,7 +163,7 @@ int igt_sysfs_choice_read(int dirfd, const char *attr,
 }
 
 /**
- * igt_sysfs_choice_selected() - Return selected token string
+ * igt_sysfs_choice_selected:
  * @choice: Parsed choice
  *
  * Returns:
@@ -179,7 +179,7 @@ const char *igt_sysfs_choice_selected(const struct igt_sysfs_choice *choice)
 }
 
 /**
- * igt_sysfs_choice_to_string() - Render a parsed choice into string
+ * igt_sysfs_choice_to_string:
  * @choice:   Parsed choice (tokens[] + selected index)
  * @buf:      Output buffer for formatted string
  * @buf_sz:   Size of @buf in bytes
@@ -235,7 +235,7 @@ int igt_sysfs_choice_to_string(const struct igt_sysfs_choice *choice,
 }
 
 /**
- * igt_sysfs_choice_find() - find token index by name
+ * igt_sysfs_choice_find:
  * @choice: parsed choice struct
  * @token: token to look for (plain name, without '[' / ']')
  *
@@ -260,7 +260,7 @@ int igt_sysfs_choice_find(const struct igt_sysfs_choice *choice,
 }
 
 /**
- * igt_sysfs_choice_to_mask() - map parsed tokens to bitmask + selection
+ * igt_sysfs_choice_to_mask:
  * @choice: parsed choice struct
  * @names: array of known token names
  * @names_sz: number of elements in @names
@@ -311,7 +311,7 @@ int igt_sysfs_choice_to_mask(const struct igt_sysfs_choice *choice,
 }
 
 /**
- * igt_sysfs_choice_format_mask() - Format a bitmask as a space-separated list of names
+ * igt_sysfs_choice_format_mask:
  * @buf: Output buffer
  * @buf_sz: Size of @buf in bytes
  * @names: Array of token names indexed by bit position
@@ -378,7 +378,7 @@ int igt_sysfs_choice_format_mask(char *buf, size_t buf_sz,
 }
 
 /**
- * igt_sysfs_choice_intersect() - Restrict a choice set to tokens common with another
+ * igt_sysfs_choice_intersect:
  * @dst:   Choice to be updated in place
  * @other: Choice providing the allowed tokens
  *
diff --git a/lib/igt_sysfs_choice.h b/lib/igt_sysfs_choice.h
index b354c774a..2894b486b 100644
--- a/lib/igt_sysfs_choice.h
+++ b/lib/igt_sysfs_choice.h
@@ -12,7 +12,7 @@
 #define IGT_SYSFS_CHOICE_MAX_TOKENS 16
 
 /**
- * struct igt_sysfs_choice - parsed sysfs enumerated choice attribute
+ * igt_sysfs_choice:
  * @tokens:      array of token strings
  * @num_tokens:  number of entries in @tokens
  * @selected:    index of the active token in @tokens, or -1 if invalid
-- 
2.53.0

