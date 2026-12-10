Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688D4606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qiov6uv8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1751710E7B5;
	Thu, 10 Dec 2026 15:22:19 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BB4110ECA0
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:19:11 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-920f97bcad4so44959476d6.0
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 07:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796915950; x=1797520750;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OsWJTlwWkWgAX1Yso1sQmE0N4d85P8MHpgRxAEHmVHg=;
 b=Qiov6uv8ZrdrnUwjoN+Pt8MRRs5etOubxDd0U8Tfmss8dP6Ji83fP6BpYy14qk+qT+
 gFsZT4i3W50r74aJ0s4HvEZt2PDaqxuFnMZMBdLTyqMVWX3jxgoX2q1UwEWSpvUWIiwO
 4TIq43v5y9fJtdahjyw4Ptcl2qJ4tew1Jy8AQq/UUmDnhwQFfEZs8p48UM1HDgdBM9Bu
 CN1Nh6cftWBIkw7nQHl+q4R+iRZLjZpSWM+DLpXRctTmys3ynE7U4Kw+RIR8I3QoZ7dS
 mvuzrnIEiJNNIjaAeLSAd1v0rcXi0CYLj14Z2Fu681PHfZfkVj1eoN8mKky4odjsE6CC
 SXHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915950; x=1797520750;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OsWJTlwWkWgAX1Yso1sQmE0N4d85P8MHpgRxAEHmVHg=;
 b=De+Sfv5jVlaZxQi1dlwz5SWvAuUzofTd4U8Dw98EY5m5lf5LAJPFm1UAMRdHfE9BzU
 q7Q9E7StoEkF0qWsOspBB5qSg/XgXeOGV24kIvbWhIfAZXKnmqUdBDJM3gixS4fo4m/a
 RxWCu+pcnuPZt9iU7L8e2NNSOH0ssyJk7x4I1ZxkSZPcRfCvrdcio6nDn1w/F1GXXmFV
 Y8m6rv7jU/oEGsZeV8GKAaEWw2I8c+IJGmpe7Bp8y1tZ36NqzYIbFLwfmztWo5zDp5nW
 +1P22Tocufky3RaM4VBaXsot4oSEnqE74itXqQWImYFtAJtAzOSKaP0Xdlrlz1+eEAhG
 rwOQ==
X-Gm-Message-State: AB4q+uH/6c9hn3sgyouoS0KH3f6nisX+QSmg8sE8BnSXwYZ40if0RoyO
 cQL3fdKr8X05XNFHBDvO8UHwST7zbtQ3c1i4uXnNGCXJt66AqB1MSuC/QZbrMTZrYB2dsawrrcI
 +kSKXihw/qLRfbAJO6itsLkydkyotGk+KH7XEsI1bpK1AbLJz0aPQ4ZYKG+BrOxxwtNjnPFg4Dj
 t+VEA8XMvnK0gvcVzm2KS1BwsBNYajkgiAWtQ2yc3ilw+tioNAEAE/GRACeKQRP3zvF1I=
X-Received: from qvqb17.prod.google.com ([2002:a0c:fb51:0:b0:921:e08:1d9a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ad4:5ccb:0:b0:91f:5a7:e8b5 with SMTP id
 6a1803df08f44-923c36a00e2mr95181506d6.19.1796915949882; 
 Thu, 10 Dec 2026 07:19:09 -0800 (PST)
Date: Thu, 10 Dec 2026 10:19:07 -0500
In-Reply-To: <20261210151908.1206970-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210151908.1206970-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210151908.1206970-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/2] tests/kms_plane_lowres: Guard intel_display_ver()
 behind is_intel_device()
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On non-Intel devices, data.devid is left as 0, and intel_display_ver(0)
returns -1u. Because -1u <= 9 evaluates to false, first_sdr_plane() and
is_sdr_plane() treat non-Intel hardware like Intel display version 10+
and index plane SDR_PLANE_BASE (3) instead of the primary plane.

On CRTCs with 3 or fewer planes, indexing plane 3 triggers an assertion
failure. On CRTCs with 4 or more planes, plane 3 is skipped in
setup_plane() and used as the main plane for higher plane indices.

Pass data into first_sdr_plane(), is_sdr_plane(), and
compatible_main_plane(), and guard the Intel display version check with
is_intel_device(data->drm_fd) so non-Intel devices always use
DRM_PLANE_TYPE_PRIMARY.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_lowres.c | 39 ++++++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/tests/kms_plane_lowres.c b/tests/kms_plane_lowres.c
index 83b8f6b17..5aae5ffcb 100644
--- a/tests/kms_plane_lowres.c
+++ b/tests/kms_plane_lowres.c
@@ -102,35 +102,40 @@ get_lowres_mode(int drmfd, igt_output_t *output,
 	return *min;
 }
 
-static igt_plane_t *first_sdr_plane(igt_output_t *output, uint32_t devid)
+static igt_plane_t *first_sdr_plane(data_t *data)
 {
-        int index;
+	int index;
 
-        index = intel_display_ver(devid) <= 9 ? 0 : SDR_PLANE_BASE;
+	if (!is_intel_device(data->drm_fd))
+		return igt_output_get_plane_type(data->output, DRM_PLANE_TYPE_PRIMARY);
 
-        return igt_output_get_plane(output, index);
+	index = intel_display_ver(data->devid) <= 9 ? 0 : SDR_PLANE_BASE;
+
+	return igt_output_get_plane(data->output, index);
 }
 
-static bool is_sdr_plane(const igt_plane_t *plane, uint32_t devid)
+static bool is_sdr_plane(const data_t *data, const igt_plane_t *plane)
 {
-        if (intel_display_ver(devid) <= 9)
-                return true;
+	if (!is_intel_device(data->drm_fd))
+		return false;
 
-        return plane->index >= SDR_PLANE_BASE;
+	if (intel_display_ver(data->devid) <= 9)
+		return true;
+
+	return plane->index >= SDR_PLANE_BASE;
 }
+
 /*
  * Mixing SDR and HDR planes results in a CRC mismatch, so use the first
  * SDR/HDR plane as the main plane matching the SDR/HDR type of the sprite
  * plane under test.
  */
-static igt_plane_t *compatible_main_plane(igt_plane_t *plane,
-					  igt_output_t *output,
-					  uint32_t devid)
+static igt_plane_t *compatible_main_plane(data_t *data, igt_plane_t *plane)
 {
-        if (is_sdr_plane(plane, devid))
-                return first_sdr_plane(output, devid);
+	if (is_sdr_plane(data, plane))
+		return first_sdr_plane(data);
 
-        return igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
+	return igt_output_get_plane_type(data->output, DRM_PLANE_TYPE_PRIMARY);
 }
 
 static bool setup_plane(data_t *data, igt_plane_t *plane)
@@ -138,8 +143,8 @@ static bool setup_plane(data_t *data, igt_plane_t *plane)
 	struct igt_fb *fb;
 
 	if (plane->type == DRM_PLANE_TYPE_PRIMARY ||
-	    plane == first_sdr_plane(data->output, data->devid) ||
-		plane->type == DRM_PLANE_TYPE_CURSOR)
+	    plane == first_sdr_plane(data) ||
+	    plane->type == DRM_PLANE_TYPE_CURSOR)
 		return false;
 
 	fb = &data->fb_plane[0];
@@ -191,7 +196,7 @@ test_planes_on_pipe_with_output(data_t *data, igt_plane_t *plane, uint64_t modif
 	igt_plane_t *primary;
 	igt_crc_t crc_lowres, crc_hires1, crc_hires2;
 
-	primary = compatible_main_plane(plane, data->output, data->devid);
+	primary = compatible_main_plane(data, plane);
 	mode = igt_output_get_mode(data->output);
 	mode_lowres = get_lowres_mode(data->drm_fd, data->output, mode);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

