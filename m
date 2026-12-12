Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF2F606A31D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HbxyVEMy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A27F10E04A;
	Sat, 12 Dec 2026 18:02:57 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD89F10E07B
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:49 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bc35989ec3so4179575e9.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098448; x=1797703248; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eh1KQDe7CUTFLVOpKuoeTVTtQXeExuAlWR3vnpq371g=;
 b=HbxyVEMyLk1kOhMLOAao7aeiiI3w3xUQiS4/x1/jAVuf0VHB7muXhErpXgUJ/CjHqP
 O7ZMeU6wJ5ZtasCpMpdZRynmOLj+a4BF2SiEkgG9TvT3LBIYKkO4QpwoyCosRvNwVsZZ
 TDfjfNC9U4FSjPA39uYarEKXjiAVOm+w3fT6vdQ8u+P5ylDIQhnm9ZMZhMeYL+JPvbZj
 XR8rKnoVZ3biEqN0C/Eo1D2Wt8CQHnwDUlnZQA1TdcR0ZUrrT5uUDpwL36ZnFHlOVDg0
 nf5DlzUuP+igsRJHc0x4FQk6sy0xz/bgM3c+pBqD/MLvyCy0vpHD40vF/61gG/UaU9zT
 djHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098448; x=1797703248;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eh1KQDe7CUTFLVOpKuoeTVTtQXeExuAlWR3vnpq371g=;
 b=qyDOGf74L95eyWR/XtmJqfJHLibajp58zls+NTLNWtX5B4rjFaX+d+3NA/ImZP/nXK
 QamC3UYDBR4SkHqsoZ7spwREks67TyIwH8l8vkbD5qSFFeiedMWyQXghnzq5wewxxMXi
 v3okUsQKBywFsylKdM7hu3yL7hJZWz2YshMaPrw3Pekv3VPSxgizjU4Lrm8pXxLq0pHa
 WJ7h5MzlKf8VUaTEoHVeLPl2m+ayFvqEqCzUWcrMYYgAIwSRYg9c0kgJyF4xaf+W+XBX
 7vHmwjyCZO+aGFGlvgsHFJsSu9JpUUkBx2YQx3ew0NvwuFnihrnhD1AeO8vx9CbqLAjd
 ArJg==
X-Gm-Message-State: APuU4Z+sCwCeGcJCf3Ze6AuNC1h5tzxRC46W5WZ5m8+0QwgSOFlFZERB
 pQClBWZe34SrTLNnuHT5IyEWge9OyH4ZJ4heo3PSz0mopNMGkBcCjvCuN8qewJHd4/b+WA==
X-Gm-Gg: AZFdTZcHOqSbJTcCFyBsvi+HvGHZlsOs6Up3sIxmHg5Tk3XTjLxLE4U+ZYxlim+RjZD
 bpFYhabxFu77tVELqQ+4wkJ2GDhX6X1Ua6GZqzAhplQHQ5QCDvkAcF3PUJ3VJ8GaHw6PuhW7bsi
 ciZlXMF1QEtrjmTXtifooZvoNhCod/1mgHnN65FcAj+GIokNHC+jNORoQTHErcHV6BlyODLPTZn
 47pY3UXIpLmchT72sAe7U9/trpHDzHywri9o54LNiXKIUSGnZcNx7jQELCkmwfBHdd/UqGzqOCG
 qHoq5lUE5BkUOMWbRl6Rrv+KR/zh3SVdAUHiqj7vtvNfL2v3v2kA4z6LhuBPd/42LeJMql93nes
 0SvwOEBIibxzYXpa2csAUPPvPoB4YbOepx5o/pEfg3sCqpqLqMKEb17xgDa6zp1Aqv0Vk7CCI0I
 lUKHyuhDUlGcwjAe0r/cH13/xF3qQvL8+ndvzL7NMw35docQRBPt7Q252GE1/iAsINdaU80NGtW
 tvjHUm+zqlblRkqRE1edg28o5gdOjftaW0gNYJM4Pn/rSp9s3qSEOtixQt9TSWDYsh+SWZlycj9
 6kUXQwOn2637tut7e9E2Qffy9sd9W2KdnvMOD3q+k/JMQU1lO0S5mJFI0tdOsqsrPa+7TftCqiz
 dptMtOxGKaXr5qg==
X-Received: by 2002:a05:600c:4f82:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bc34d58b34mr44017735e9.23.1797098447811; 
 Sat, 12 Dec 2026 10:00:47 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:47 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>
Subject: [PATCH i-g-t 02/20] lib/unigraf: Convert doc comments to gtk-doc
 format
Date: Sat, 12 Dec 2026 17:59:33 +0000
Message-ID: <20261212175952.61212-3-lmamrikishvili01@gmail.com>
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

The doc comments in unigraf.c and unigraf.h use kernel-doc syntax
("name() - short description"), which gtk-doc can't parse, and building
docs reports "Symbol name not found at the start of the comment block"
for them. Convert them to the gtk-doc layout: symbol line, parameters,
description, then Returns. Drop short descriptions that only repeat the
long description.

While at it:
- unigraf_unplug() was documented as unigraf_plug
- unigraf_exit_handler() referred to a nonexistent unigraf_deinit,
  instead it calls unigraf_close_device()
- the UNIGRAF_EDID_MAX_SIZE description ended in a stray "The"
- unigraf_set_mst_stream_count() had no @count description
- the unigraf_set_max_link_rate() prototype in unigraf.h named its
  parameter rate, while the definition and its comment use bandwidth;
  rename it to bandwidth

No functional changes. This removes all "Symbol name not found" warnings
for unigraf.c and unigraf.h from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/vendor/unigraf/unigraf.c | 176 +++++++++++++++++++++++------------
 lib/vendor/unigraf/unigraf.h |   4 +-
 2 files changed, 121 insertions(+), 59 deletions(-)

diff --git a/lib/vendor/unigraf/unigraf.c b/lib/vendor/unigraf/unigraf.c
index 30ee3c72b..1c4b29561 100644
--- a/lib/vendor/unigraf/unigraf.c
+++ b/lib/vendor/unigraf/unigraf.c
@@ -29,64 +29,88 @@ static char *unigraf_connector_name;
 static bool unigraf_crc;
 
 /**
- * UNIGRAF_NAME_MAX - Maximum name length to be used for TSI functions
+ * UNIGRAF_NAME_MAX:
+ *
+ * Maximum name length to be used for TSI functions.
  */
 #define UNIGRAF_NAME_MAX 1024
 
 /**
- * UNIGRAF_CONFIG_GROUP - Name of the unigraf group in the configuration file
+ * UNIGRAF_CONFIG_GROUP:
+ *
+ * Name of the unigraf group in the configuration file.
  */
 #define UNIGRAF_CONFIG_GROUP "Unigraf"
 
 /**
- * UNIGRAF_CONFIG_DEVICE_NAME - Key of the device name in the configuration file
+ * UNIGRAF_CONFIG_DEVICE_NAME:
+ *
+ * Key of the device name in the configuration file.
  */
 #define UNIGRAF_CONFIG_DEVICE_NAME "Device"
 
 /**
- * UNIGRAF_CONFIG_DEVICE_ROLE - Key of the device role in the configuration file
+ * UNIGRAF_CONFIG_DEVICE_ROLE:
+ *
+ * Key of the device role in the configuration file.
  */
 #define UNIGRAF_CONFIG_DEVICE_ROLE "Role"
 
 /**
- * UNIGRAF_CONFIG_INPUT_NAME - Key of the input name in the configuration file
+ * UNIGRAF_CONFIG_INPUT_NAME:
+ *
+ * Key of the input name in the configuration file.
  */
 #define UNIGRAF_CONFIG_INPUT_NAME "Input"
 
 /**
- * UNIGRAF_CONFIG_CONNECTOR_NAME - Key of the connector name in the configuration file
+ * UNIGRAF_CONFIG_CONNECTOR_NAME:
+ *
+ * Key of the connector name in the configuration file.
  */
 #define UNIGRAF_CONFIG_CONNECTOR_NAME "Connector"
 
 /**
- * UNIGRAF_CONFIG_EDID_NAME - Key of the EDID name in the configuration file
+ * UNIGRAF_CONFIG_EDID_NAME:
+ *
+ * Key of the EDID name in the configuration file.
  */
 #define UNIGRAF_CONFIG_EDID_NAME "EDID"
 
 /**
- * UNIGRAF_CONFIG_USE_CRC_NAME - Key of the CRC selection in the configuration file
+ * UNIGRAF_CONFIG_USE_CRC_NAME:
+ *
+ * Key of the CRC selection in the configuration file.
  */
 #define UNIGRAF_CONFIG_USE_CRC_NAME "UseCRC"
 
 /**
- * UNIGRAF_CONFIG_MST_STREAM_COUNT - Key for the stream count configuration
+ * UNIGRAF_CONFIG_MST_STREAM_COUNT:
+ *
+ * Key for the stream count configuration.
  *
  * Set to 0 to use SST, 1..4 for MST
  */
 #define UNIGRAF_CONFIG_MST_STREAM_COUNT "MSTStreams"
 
 /**
- * UNIGRAF_DEFAULT_ROLE_NAME - Default role name to search on the unigraf device
+ * UNIGRAF_DEFAULT_ROLE_NAME:
+ *
+ * Default role name to search on the unigraf device.
  */
 #define UNIGRAF_DEFAULT_ROLE_NAME "USB-C, DP Alt Mode Source and Sink"
 
 /**
- * UNIGRAF_DEFAULT_INPUT_NAME - Default input name to search on the unigraf device
+ * UNIGRAF_DEFAULT_INPUT_NAME:
+ *
+ * Default input name to search on the unigraf device.
  */
 #define UNIGRAF_DEFAULT_INPUT_NAME "DP RX"
 
 /**
- * UNIGRAF_EDID_MAX_SIZE - Max EDID size that can be read from the unigraf. The
+ * UNIGRAF_EDID_MAX_SIZE:
+ *
+ * Max EDID size that can be read from the unigraf.
  */
 #define UNIGRAF_EDID_MAX_SIZE 2048
 
@@ -104,12 +128,14 @@ static void unigraf_close_device(void)
 }
 
 /**
- * unigraf_exit_handler - Handle the exit signal and clean up unigraf resources.
+ * unigraf_exit_handler:
  * @sig: The signal number received.
  *
+ * Handles the exit signal and cleans up unigraf resources.
+ *
  * This function is called when the program receives an exit signal. It ensures
- * that all unigraf resources are properly cleaned up by calling unigraf_deinit
- * for each open instance.
+ * that all unigraf resources are properly cleaned up by calling
+ * unigraf_close_device().
  */
 static void unigraf_exit_handler(int sig)
 {
@@ -127,11 +153,12 @@ static void unigraf_init(void)
 }
 
 /**
- * unigraf_write_u32 - Write a 32-bit value to a TSI configuration item
+ * unigraf_write_u32:
  * @config_id: The configuration item ID to write to
  * @value: The 32-bit value to write
  *
- * This macro writes a 32-bit value to the specified TSI configuration item.
+ * Writes a 32-bit value to a TSI configuration item.
+ *
  * This is a macro to have the proper line information when using unigraf_debug.
  */
 #define unigraf_write_u32(config_id, value)									\
@@ -143,10 +170,11 @@ static void unigraf_init(void)
 	})
 
 /**
- * unigraf_read_u32 - Read a 32-bit value from a TSI configuration item with error handling
+ * unigraf_read_u32:
  * @config_id: The configuration item ID to read from
  *
- * This macro reads a 32-bit value from the specified TSI configuration item.
+ * Reads a 32-bit value from a TSI configuration item with error handling.
+ *
  * It includes error handling and debug output. This is a macro to have the proper
  * line information when using unigraf_debug.
  *
@@ -162,10 +190,12 @@ static void unigraf_init(void)
 	})
 
 /**
- * unigraf_write() - Helper to write a value to unigraf
+ * unigraf_write:
  * @config: config id to write
  * @data: data to write
  * @data_len: length of the data
+ *
+ * Helper to write a value to unigraf.
  */
 static void unigraf_write(TSI_CONFIG_ID config, const void *data, size_t data_len)
 {
@@ -175,7 +205,9 @@ static void unigraf_write(TSI_CONFIG_ID config, const void *data, size_t data_le
 }
 
 /**
- * unigraf_device_count() - Return the number of scanned devices
+ * unigraf_device_count:
+ *
+ * Returns the number of scanned devices.
  *
  * Must be called after a unigraf_rescan_devices().
  */
@@ -295,9 +327,11 @@ static void unigraf_autodetect_connector(int drm_fd)
 }
 
 /**
- * unigraf_get_connector() - Get a DRM connector for the Unigraf device
+ * unigraf_get_connector:
  * @drm_fd: DRM file descriptor
  *
+ * Gets a DRM connector for the Unigraf device.
+ *
  * Returns: A pointer to the drmModeConnector connected to the unigraf device,
  * or NULL if the operation failed. The caller is responsible for freeing this
  * pointer with drmModeFreeConnector().
@@ -310,9 +344,11 @@ drmModeConnectorPtr unigraf_get_connector(int drm_fd)
 }
 
 /**
- * unigraf_get_connector_id_by_stream() - Get a connector id from a stream id
+ * unigraf_get_connector_id_by_stream:
  * @drm_fd: DRM device where the unigraf is attached
  * @stream_id: Stream id in the MST streams
+ *
+ * Gets a connector id from a stream id.
  */
 int unigraf_get_connector_id_by_stream(int drm_fd, int stream_id)
 {
@@ -351,15 +387,16 @@ int unigraf_get_connector_id_by_stream(int drm_fd, int stream_id)
 }
 
 /**
- * unigraf_open_device() - Search and open a device.
+ * unigraf_open_device:
  * @drm_fd: File descriptor of the currently used drm device
  *
+ * Searches and opens a device.
+ *
  * Assert if:
  * - called outside tests / fixup
  * - TSI library raise errors
- * Returns: true if a device was found and initialized, otherwise false.
  *
- * This function searches for a compatible device and opens it.
+ * Returns: true if a device was found and initialized, otherwise false.
  */
 bool unigraf_open_device(int drm_fd)
 {
@@ -526,9 +563,11 @@ bool unigraf_open_device(int drm_fd)
 }
 
 /**
- * unigraf_require_device() - Search and open a device.
+ * unigraf_require_device:
  * @drm_fd: File descriptor of the currently used drm device
  *
+ * Searches and opens a device.
+ *
  * This is a shorthand to reduce test boilerplate when a unigraf device must be present.
  */
 void unigraf_require_device(int drm_fd)
@@ -537,7 +576,9 @@ void unigraf_require_device(int drm_fd)
 }
 
 /**
- * unigraf_reset() - Reset the Unigraf device
+ * unigraf_reset:
+ *
+ * Resets the Unigraf device.
  *
  * This function performs a hardware reset of the Unigraf device, restoring it to a
  * default state. This includes resetting all configuration parameters, stream settings,
@@ -555,10 +596,12 @@ void unigraf_reset(void)
 }
 
 /**
- * unigraf_read_edid() - Read the EDID from the specified stream
+ * unigraf_read_edid:
  * @stream: The stream ID to read the EDID from
  * @edid_size: Pointer to an integer where the size of the EDID will be stored
  *
+ * Reads the EDID from the specified stream.
+ *
  * Returns: A pointer to the EDID structure, or NULL if the operation failed. The caller
  * is responsible to free this pointer.
  */
@@ -579,7 +622,7 @@ struct edid *unigraf_read_edid(uint32_t stream, uint32_t *edid_size)
 }
 
 /**
- * unigraf_write_edid() - Write EDID data to the specified stream
+ * unigraf_write_edid:
  * @stream: The stream ID to write the EDID to
  * @edid: Pointer to the EDID structure to write
  * @edid_size: Size of the EDID data in bytes
@@ -595,7 +638,7 @@ void unigraf_write_edid(uint32_t stream, const struct edid *edid, uint32_t edid_
 }
 
 /**
- * unigraf_hpd_assert() - Assert Hot Plug Detect signal
+ * unigraf_hpd_assert:
  *
  * This function asserts the HPD signal, simulating a device connection.
  */
@@ -605,7 +648,7 @@ void unigraf_hpd_assert(void)
 }
 
 /**
- * unigraf_hpd_pulse() - Pulse the Hot Plug Detect signal
+ * unigraf_hpd_pulse:
  * @duration: The duration in milliseconds for which the HPD signal should be pulsed
  *
  * This function pulses the HPD signal for the specified duration.
@@ -622,7 +665,7 @@ void unigraf_hpd_pulse(int duration)
 }
 
 /**
- * unigraf_hpd_deassert() - Deassert Hot Plug Detect signal
+ * unigraf_hpd_deassert:
  *
  * This function deasserts the HPD signal, simulating a device disconnection.
  */
@@ -632,7 +675,7 @@ void unigraf_hpd_deassert(void)
 }
 
 /**
- * unigraf_plug() - Emulate a cable unplug
+ * unigraf_unplug:
  *
  * This function will emulate a full cable unplug (not a simple HPD line change)
  */
@@ -644,7 +687,7 @@ void unigraf_unplug(void)
 }
 
 /**
- * unigraf_plug() - Emulate a cable plug
+ * unigraf_plug:
  *
  * This function will emulate a full cable plug (not a simple HPD line change)
  */
@@ -656,7 +699,7 @@ void unigraf_plug(void)
 }
 
 /**
- * unigraf_set_sst() - Configure the device for Single Stream Transport mode
+ * unigraf_set_sst:
  *
  * This function sets the device to operate in Single Stream Transport (SST) mode.
  */
@@ -671,7 +714,7 @@ void unigraf_set_sst(void)
 }
 
 /**
- * unigraf_set_mst() - Configure the device for Multi Stream Transport mode
+ * unigraf_set_mst:
  *
  * This function sets the device to operate in Multi Stream Transport (MST) mode.
  */
@@ -686,8 +729,10 @@ void unigraf_set_mst(void)
 }
 
 /**
- * unigraf_get_mst_stream_max_count() - Get the maximum number of stream count accepted by the
- * device
+ * unigraf_get_mst_stream_max_count:
+ *
+ * Gets the maximum number of stream count accepted by the device.
+ *
  * Caution: This function can be destructive to some configuration: the only way to get the
  * information is to try and read the new value.
  */
@@ -702,7 +747,9 @@ int unigraf_get_mst_stream_max_count(void)
 }
 
 /**
- * unigraf_get_mst_stream_count() - Get the current number of MST streams
+ * unigraf_get_mst_stream_count:
+ *
+ * Gets the current number of MST streams.
  *
  * Returns: The current number of MST streams configured on the device.
  */
@@ -712,9 +759,12 @@ int unigraf_get_mst_stream_count(void)
 }
 
 /**
- * unigraf_set_mst_stream_count() - Set the number of accepted stream count
+ * unigraf_set_mst_stream_count:
+ * @count: Number of MST streams to accept
+ *
+ * Sets the number of accepted stream count.
  *
- * Returns true when the stream count was properly applied, false if the final stream count
+ * Returns: true when the stream count was properly applied, false if the final stream count
  * is not the one requested
  */
 bool unigraf_set_mst_stream_count(int count)
@@ -734,11 +784,12 @@ bool unigraf_set_mst_stream_count(int count)
 }
 
 /**
- * unigraf_select_stream() - Select the active stream for the device
+ * unigraf_select_stream:
  * @stream: The stream index to select
  *
- * This function selects the active stream for the device. The stream index
- * should be a valid stream number that the device supports.
+ * Selects the active stream for the device.
+ *
+ * The stream index should be a valid stream number that the device supports.
  */
 void unigraf_select_stream(int stream)
 {
@@ -746,7 +797,7 @@ void unigraf_select_stream(int stream)
 }
 
 /**
- * unigraf_read_crc() - Read the CRC values from the Unigraf device
+ * unigraf_read_crc:
  * @stream: Stream to grab the CRC from
  * @out: Pointer to an igt_crc_t structure where the CRC values will be stored
  *
@@ -767,7 +818,9 @@ void unigraf_read_crc(int stream, igt_crc_t *out)
 }
 
 /**
- * unigraf_use_crc() - Check if Unigraf device should be used for CRC computation
+ * unigraf_use_crc:
+ *
+ * Checks if Unigraf device should be used for CRC computation.
  *
  * Returns: true if the Unigraf device should be used for CRC computation,
  *          false otherwise.
@@ -785,10 +838,11 @@ static void unigraf_read_msa(void)
 }
 
 /**
- * unigraf_assert_stream_timings() - Assert that the received stream on unigraf
- * matches the mode_info
+ * unigraf_assert_stream_timings:
  * @stream: Stream id on the unigraf
  * @mode_info: Mode to compare with
+ *
+ * Asserts that the received stream on unigraf matches the mode_info.
  */
 void unigraf_assert_stream_timings(int stream, drmModeModeInfoPtr mode_info)
 {
@@ -813,7 +867,7 @@ void unigraf_assert_stream_timings(int stream, drmModeModeInfoPtr mode_info)
 }
 
 /**
- * unigraf_set_max_lane_count() - Set the maximum number of lanes advertised to the DUT
+ * unigraf_set_max_lane_count:
  * @count: The maximum number of lanes to configure on the device
  *
  * This function sets the maximum number of lanes that the device will advertise on the DP link.
@@ -826,7 +880,9 @@ void unigraf_set_max_lane_count(uint32_t count)
 }
 
 /**
- * unigraf_get_max_lane_count() - Get the maximum number of lanes supported by the device
+ * unigraf_get_max_lane_count:
+ *
+ * Gets the maximum number of lanes supported by the device.
  *
  * Returns: The maximum number of lanes supported by the device.
  */
@@ -841,7 +897,9 @@ int unigraf_get_max_lane_count(void)
 }
 
 /**
- * unigraf_get_lt_rate() - Get the current link training rate
+ * unigraf_get_lt_rate:
+ *
+ * Gets the current link training rate.
  *
  * Returns: The current link training rate in units of 270 MHz.
  */
@@ -851,7 +909,9 @@ uint32_t unigraf_get_lt_rate(void)
 }
 
 /**
- * unigraf_get_lt_lane_count() - Get the current link training lane count
+ * unigraf_get_lt_lane_count:
+ *
+ * Gets the current link training lane count.
  *
  * Returns: The current number of lanes being used in link training.
  */
@@ -861,7 +921,7 @@ uint32_t unigraf_get_lt_lane_count(void)
 }
 
 /**
- * unigraf_set_max_link_rate() - Set the maximum link rate advertised to the DUT
+ * unigraf_set_max_link_rate:
  * @bandwidth: The maximum link rate to configure on the device. Actual value is
  *        @bandwidth * 270000 kHz. Common values can be found in enum unigraf_rate
  *
@@ -875,7 +935,9 @@ void unigraf_set_max_link_rate(int bandwidth)
 }
 
 /**
- * unigraf_get_max_link_rate() - Get the maximum link rate supported by the device
+ * unigraf_get_max_link_rate:
+ *
+ * Gets the maximum link rate supported by the device.
  *
  * Returns: The maximum link rate supported by the device. The value returned must be multiplied by
  *          270000 to get the value in kHz.
@@ -886,10 +948,10 @@ int unigraf_get_max_link_rate(void)
 }
 
 /**
- * unigraf_rate_to_kbs - Convert a rate value to kilobits per second
+ * unigraf_rate_to_kbs:
  * @rate: The rate value to convert
  *
- * This function converts a rate value to kilobits per second (kbps).
+ * Converts a rate value to kilobits per second.
  *
  * Returns: The converted rate in kilobits per second
  */
diff --git a/lib/vendor/unigraf/unigraf.h b/lib/vendor/unigraf/unigraf.h
index 1570be3fe..d2d9e0ad5 100644
--- a/lib/vendor/unigraf/unigraf.h
+++ b/lib/vendor/unigraf/unigraf.h
@@ -16,7 +16,7 @@
 #include "igt_fb.h"
 
 /**
- * unigraf_assert: Helper macro to assert a TSI return value and retrieve a detailed error message.
+ * unigraf_assert:
  * @result: libTSI return value to check
  *
  * This macro checks the return value of a libTSI function call. If the return value indicates an
@@ -93,7 +93,7 @@ enum unigraf_rate {
 	UNIGRAF_RATE_8_10_GHZ = 30,
 };
 
-void unigraf_set_max_link_rate(int rate);
+void unigraf_set_max_link_rate(int bandwidth);
 
 int unigraf_get_max_link_rate(void);
 
-- 
2.53.0

