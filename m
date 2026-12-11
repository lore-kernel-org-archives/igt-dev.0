Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B83606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p1127i07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB34410EA10;
	Fri, 11 Dec 2026 19:11:39 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD1F510EE35
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:06:26 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d32f54d21so21547081cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797015986; x=1797620786;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QyjzircyKa/+nZt3wK+ru6vDNAgsFRSflb4pzuF/1NQ=;
 b=p1127i074cyPg58CUBJJGfl10IcK9RVXz9VMzppiMtp5oTj6M6nMLxbrGsoqEXgbIF
 mRh3BUHVR9X9Kvr+emUFDuO8yMzQJkv3lhUWuVQtbBv79fB6l0395gcYUCtd43UHGhwS
 ani2qXLgoUOKELrWqJPlD93PpkxIA5SiUqpzwp86mGni6cz4mwk69TaSGksCQ5bnjZj7
 UCwEmZOa59fnbVIyQhHfyJj64pPxTeDDIO215Wi5tcR5XX+Jux1LhfQHcjddne7WYnqZ
 OjcEOYdH/P0SDugfZA23r5E36LWCxUiss5W81Inp544zWYkOXHxcCM751jCueO5DOMbB
 zU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015986; x=1797620786;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QyjzircyKa/+nZt3wK+ru6vDNAgsFRSflb4pzuF/1NQ=;
 b=OEvHFF6CQE4gNZXeW+fGp0rUolEkAukxuAbKpT24TtpRvSiiHbHYsyT/gmt4seOHeE
 SYdBYNvflQpBuTbapcB2lhX0H0el6jihvezEU66RJ/d7XXTvaIxy+pNUGSq7OUUuuYER
 cQBRI/Kl9XbVFzAnJRohba+EJoNAU7IZN8wU0Zz+BxrnEHjpLbilXyGy3Q86OBC4J6tr
 n2VJg863KvlcRjhtv2w0/V7ZYiFbNXxE9xV3ik93ewZkfmnpOuemKiU/rMOr2lJInxud
 fe4b7eywzRWEtysAJVZ8ZeVwZlkbhqadsrWpyzfb01qz5zlpZxc/Jw6LP76F8eP+UwdA
 E7jw==
X-Gm-Message-State: APuU4Z8p+x6lBYDQGETQLMm09u9HOPoThQ5Mk49+EgD7W/Ydl88R9zkk
 vpBe1HznkhKO/tpychLCbo3jajlo6RFuckvYWQRXrnkMT9jd5JiBDgPRf3+CvMHSj+g2kshz58N
 W+YMkl4p/Hc1gHAcjaDvX+ebXfuLMIoGwLQHToWZey5gd8RBynUqMJhUCgeCPL8p9iYAOvvkPGU
 4GmFW6FHabPt4gwCZwQS6NlphZeDniNxVwT41kRtDGLf8iOcGXGfdMBEyk3pnHebSYQJY=
X-Received: from qtbci10.prod.google.com
 ([2002:a05:622a:260a:b0:536:3a5d:8330])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5d56:0:b0:55d:33e9:59c with SMTP id
 d75a77b69052e-55e9908fb8cmr64438131cf.15.1797015985470; 
 Fri, 11 Dec 2026 11:06:25 -0800 (PST)
Date: Fri, 11 Dec 2026 14:06:22 -0500
In-Reply-To: <20261211190623.2436529-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211190623.2436529-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190623.2436529-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/2] tests/kms_plane_lowres: Guard
 intel_display_ver() behind is_intel_device()
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Mark Yacoub <markyacoub@google.com>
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

On CRTCs with 3 or fewer planes, indexing plane 3 hits igt_require_f()
in igt_crtc_get_plane() and skips the test, even when an overlay plane
is present. On CRTCs with 4 or more planes, plane 3 is skipped in
setup_plane() and used as the main plane for higher plane indices.

Pass data into first_sdr_plane(), is_sdr_plane(), and
compatible_main_plane(), and guard the Intel display version check with
is_intel_device(data->drm_fd) so non-Intel devices always use
DRM_PLANE_TYPE_PRIMARY.

Also require at least one DRM_PLANE_TYPE_OVERLAY plane in
test_planes_on_pipe() before looping over planes. Previously,
overlay-less CRTCs with 3 or fewer planes skipped by accident when
first_sdr_plane() indexed plane 3; without an explicit overlay check,
they skip primary and cursor in setup_plane() and fail at
igt_assert(tested > 0).

v2:
- Require at least one DRM_PLANE_TYPE_OVERLAY plane in
  test_planes_on_pipe() so overlay-less CRTCs skip cleanly instead of
  failing at igt_assert(tested > 0) (Gil Dekel).
- Fix the commit message to note that indexing plane 3 on CRTCs with
  <= 3 planes skips via igt_require_f() rather than asserting
  (Gil Dekel).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_lowres.c | 43 ++++++++++++++++++++++++----------------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/tests/kms_plane_lowres.c b/tests/kms_plane_lowres.c
index 83b8f6b17..0671f398d 100644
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
+
+	if (intel_display_ver(data->devid) <= 9)
+		return true;
 
-        return plane->index >= SDR_PLANE_BASE;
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
 
@@ -271,6 +276,10 @@ test_planes_on_pipe(data_t *data, uint64_t modifier)
 	igt_plane_t *plane;
 	unsigned tested = 0;
 
+	igt_require_f(igt_crtc_count_plane_type(data->crtc,
+						DRM_PLANE_TYPE_OVERLAY) > 0,
+		      "No overlay planes found\n");
+
 	for_each_plane_on_crtc(data->crtc,
 			       plane)
 		tested += test_planes_on_pipe_with_output(data, plane, modifier);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

