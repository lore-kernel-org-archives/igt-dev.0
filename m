Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100D3606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eiUwuxYK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6D9610E626;
	Fri, 18 Dec 2026 21:04:21 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 858BC10E626
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:02:11 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d53d0bd3dso22823921cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797627730; x=1798232530;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=13v4/EnSG2ngLZZPCELGrt+CLhWIJii6qIVoqA+AQIc=;
 b=eiUwuxYKLFXR3me3G/irS3epUtrUyQHr7W+AD0Y+JNGuZj30rq8dI45bQHIjWsc30r
 WNl+snulMCTos2GfvCiT+0H6YDOZtp7yhrXmMr+l3x5MjoG4ZyasAxfRwA1kHgif4yWH
 T1NFtv4FUPjEVUJlzYhrd6bm2fxL2TBfNggdMCxWcoMJx5VM/Z2fSNznlwJOSqgcKCll
 l110vzZTRStFFhAi+e4cDbgz7bOdJ5XwBeYqlMW2fZ1sjlFwfbB1TpfFsZ/j8dfvnBco
 9HdfemJgsTx3LtGb1m3HKVSJ1sbO5bFYAW4qluVndrcoe9KgjiX/hXfxKrZOHk3LK5Nj
 /eWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797627730; x=1798232530;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=13v4/EnSG2ngLZZPCELGrt+CLhWIJii6qIVoqA+AQIc=;
 b=iaKpZhmh3cfVCWADeRl1z4VJh0P3s56gy9Th50JVB4KiALWrT9ut1uVT1fm+dbuL3E
 6pZDYiRDwlzTx+Li2iZhaROEQzsQ9dlui+TSm838Bj3W5/lRae2brvbDfOSZcsNNf4e6
 6fk1BR0RDS9KGrNPSLUaovvZfv3jAiA8DcMFeUIoLuRhSTXbOQl5IAYA1ZY2z1Allzjg
 CqwTbtq8f8Kr+uXwQN7Kpmjt1caENSEkX21LtkbNGzRHuy9HlZf9zTi0hrdSkeia4f4u
 kpz4nv9uiW4eGPYWdWSS+B8wrB9AvMSVuHGPnKmunFgvp76k8HdAXIniJ02QI8eZ4Xcq
 DWCQ==
X-Gm-Message-State: AB4q+uF6PTjIOH608ELvf2XhxXPYW2h8IRDZBXBQTDhv/KTJLBSOEv+c
 Io2aTzwNxDJf5sa7BOMnWypYbubBMF2+OOmhe/tM5SbmJ8sFXpPhLR+32qChEEbGwwut2w2gu3w
 oQH8YKCJzupfeNgiiLNSpZnO+hNWTTc8YeXxBn18nq5nextVJUnVIhw7IJ+n0WeRexmGMuc9rkY
 ggMfGOr77tDaRpg//d+YSlIl7hCNnY8cnAJ/YmQwpVPF2Rs3q3wNyBAUXO3bKdg+nnVWs=
X-Received: from qvqm2.prod.google.com ([2002:ad4:5042:0:b0:921:da05:965e])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1b22:b0:55c:22b:6b2 with SMTP id
 d75a77b69052e-5606698dcfcmr20354851cf.7.1797627730008; 
 Fri, 18 Dec 2026 13:02:10 -0800 (PST)
Date: Fri, 18 Dec 2026 16:01:46 -0500
In-Reply-To: <20261218210207.1287859-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218210207.1287859-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218210207.1287859-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/4] tests/intel/kms_pipe_stress: Fix CRTC pairing,
 modeset, and cleanup
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Jani Nikula <jani.nikula@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Sowmiya S <sowmiya.s@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use igt_assign_crtcs_for_outputs() and crtc->crtc_index instead of raw
drmModeGetResources() sequential pipe indexing so connector filters,
possible_crtcs masks, and CRTC counts are respected. Store each CRTC's
highest mode by value so igt_output_set_crtc() refreshing connector
config cannot invalidate the mode pointer.

Validate mode and planes together in crtc_stress() instead of committing
a plane-less active CRTC, start unrotated primary planes at full mode
size for drivers that disallow positioned primary planes, skip failed
pipes cleanly on subsequent iterations, and assert that at least one
pipe is stressed and CRC-checked so modeset failures do not silently
pass.

Clamp non-cursor plane counts to MAX_PLANES before creating
framebuffers, only allocate an ARGB8888 cursor framebuffer when the CRTC
cursor plane supports it, reset display state before removing
framebuffers, clear freed pipe_crc pointers, and close drm_fd in the
exit fixture.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Sowmiya S <sowmiya.s@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_pipe_stress.c | 338 +++++++++++++++-------------------
 1 file changed, 145 insertions(+), 193 deletions(-)

diff --git a/tests/intel/kms_pipe_stress.c b/tests/intel/kms_pipe_stress.c
index cc222dbc1..fbf9761a4 100644
--- a/tests/intel/kms_pipe_stress.c
+++ b/tests/intel/kms_pipe_stress.c
@@ -149,7 +149,8 @@ struct data {
 	uint64_t modifier;
 	uint32_t devid;
 	struct buf_ops *bops;
-	drmModeModeInfo *last_mode[IGT_MAX_PIPES];
+	bool has_mode[IGT_MAX_PIPES];
+	bool mode_applied[IGT_MAX_PIPES];
 	struct igt_fb fb[IGT_MAX_PIPES * MAX_PLANES];
 	struct igt_fb cursor_fb[IGT_MAX_PIPES];
 	pthread_t cpu_thread[MAX_CORES];
@@ -160,9 +161,8 @@ struct data {
 	struct thread_context cpu_context[MAX_CORES];
 	struct gpu_context gpu_context[IGT_MAX_PIPES];
 	pthread_mutex_t gpu_fill_lock;
-	drmModeModeInfo *highest_mode[IGT_MAX_PIPES];
-	drmModeConnectorPtr *connectors;
-	drmModeRes *mode_resources;
+	drmModeModeInfo highest_mode[IGT_MAX_PIPES];
+	igt_output_t *assigned_output[IGT_MAX_PIPES];
 	int number_of_cores;
 	igt_pipe_crc_t *pipe_crc[IGT_MAX_PIPES];
 };
@@ -256,9 +256,9 @@ static void *gpu_load(void *ptr)
 	int pixels =3D 0;
 	uint32_t region;
=20
-	mode =3D data->highest_mode[pipe];
-	if (!mode)
+	if (!data->has_mode[pipe])
 		return NULL;
+	mode =3D &data->highest_mode[pipe];
=20
 	frame_width =3D mode->hdisplay;
 	frame_height =3D mode->vdisplay;
@@ -270,8 +270,7 @@ static void *gpu_load(void *ptr)
 	else
 		region =3D vram_if_possible(data->drm_fd, 0);
=20
-	context->buf =3D create_buf(data, data->highest_mode[pipe]->hdisplay,
-				  data->highest_mode[pipe]->vdisplay, region);
+	context->buf =3D create_buf(data, mode->hdisplay, mode->vdisplay, region)=
;
=20
 	while (data->gpu_thread_state[pipe] !=3D STOPPED) {
=20
@@ -315,28 +314,6 @@ static void *gpu_load(void *ptr)
 	return NULL;
 }
=20
-static int commit_mode(struct data *data, igt_output_t *output,
-		       igt_crtc_t *crtc, drmModeModeInfo *mode)
-{
-	int ret;
-
-	igt_output_override_mode(output, mode);
-	igt_output_set_crtc(output, crtc);
-
-	ret =3D igt_display_try_commit_atomic(&data->display,
-					    DRM_MODE_ATOMIC_TEST_ONLY |
-					    DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
-	if (ret) {
-		igt_warn("Could not commit mode: \n");
-		kmstest_dump_mode(mode);
-		return ret;
-	}
-
-	igt_display_commit2(&data->display, COMMIT_ATOMIC);
-
-	return 0;
-}
-
 static void cursor_plane_set_fb(igt_plane_t *plane, struct igt_fb *fb,
 				int width, int height)
 {
@@ -382,12 +359,13 @@ static int try_plane_scaling(struct data *data, igt_p=
lane_t *plane,
 static void cleanup_plane_fbs(struct data *data, igt_crtc_t *crtc, int sta=
rt,
 			      int end)
 {
+	int idx =3D crtc->crtc_index;
 	int i =3D start;
=20
 	while (i < end) {
 		igt_remove_fb(data->display.drm_fd,
-			      &data->fb[crtc->hardware_pipe * MAX_PLANES + i]);
-		data->fb[crtc->hardware_pipe * MAX_PLANES + i].fb_id =3D 0;
+			      &data->fb[idx * MAX_PLANES + i]);
+		data->fb[idx * MAX_PLANES + i].fb_id =3D 0;
 		i++;
 	}
 }
@@ -396,34 +374,25 @@ static int crtc_stress(struct data *data, igt_output_=
t *output,
 		       igt_crtc_t *crtc, drmModeModeInfo *mode)
 {
 	igt_plane_t *plane;
+	int idx =3D crtc->crtc_index;
 	int i =3D 0;
 	int ret;
-	bool new_mode =3D false;
 	uint64_t cursor_width, cursor_height;
=20
+	if (data->mode_applied[idx])
+		return 0;
+
+	if (data->num_planes[idx] <=3D 0)
+		return -EINVAL;
+
 	do_or_die(drmGetCap(data->drm_fd, DRM_CAP_CURSOR_WIDTH, &cursor_width));
 	do_or_die(drmGetCap(data->drm_fd, DRM_CAP_CURSOR_HEIGHT, &cursor_height))=
;
=20
 	if (!mode)
 		mode =3D igt_output_get_mode(output);
=20
-	if (data->last_mode[crtc->hardware_pipe] !=3D mode) {
-		ret =3D commit_mode(data, output,
-				  crtc, mode);
-
-		if (ret)
-			return ret;
-
-		data->last_mode[crtc->hardware_pipe] =3D mode;
-		new_mode =3D true;
-	}
-
-	/*
-	 * Looks like we can't have planes on that pipe at all
-	 * or mode hasn't changed
-	 */
-	if (!data->num_planes[crtc->hardware_pipe] || !new_mode)
-		return 0;
+	igt_output_override_mode(output, mode);
+	igt_output_set_crtc(output, crtc);
=20
 	/* Set up overlay/primary planes up to the configured limit. */
 	for_each_plane_on_crtc(crtc, plane) {
@@ -432,18 +401,24 @@ static int crtc_stress(struct data *data, igt_output_=
t *output,
 		if (plane->type =3D=3D DRM_PLANE_TYPE_CURSOR)
 			continue;
=20
-		plane_width =3D (mode->hdisplay * 3) / 4;
-		plane_height =3D (mode->vdisplay * 3) / 4;
+		if (plane->type =3D=3D DRM_PLANE_TYPE_PRIMARY &&
+		    !plane_needs_rotation(data->drm_fd, data->modifier, plane)) {
+			plane_width =3D mode->hdisplay;
+			plane_height =3D mode->vdisplay;
+		} else {
+			plane_width =3D (mode->hdisplay * 3) / 4;
+			plane_height =3D (mode->vdisplay * 3) / 4;
+		}
=20
 		/*
 		 * Set the source crop to match the initial destination
 		 * size (no upscaling).  Keeping source =3D=3D destination
 		 * prevents the downscale ratio from exceeding the
-		 * hardware limit (~3=C3=97) when the destination is halved
+		 * hardware limit (~3x) when the destination is halved
 		 * in the reduction loop below.
 		 */
 		universal_plane_set_fb(plane,
-				       &data->fb[crtc->hardware_pipe * MAX_PLANES + i],
+				       &data->fb[idx * MAX_PLANES + i],
 				       plane_width, plane_height);
=20
 		ret =3D try_plane_scaling(data, plane, plane_width, plane_height);
@@ -456,7 +431,7 @@ static int crtc_stress(struct data *data, igt_output_t =
*output,
 			plane_height /=3D 2;
=20
 			/* Keep source crop in sync with the reduced destination. */
-			igt_fb_set_size(&data->fb[crtc->hardware_pipe * MAX_PLANES + i],
+			igt_fb_set_size(&data->fb[idx * MAX_PLANES + i],
 					plane, plane_width, plane_height);
=20
 			ret =3D try_plane_scaling(data, plane, plane_width, plane_height);
@@ -465,11 +440,9 @@ static int crtc_stress(struct data *data, igt_output_t=
 *output,
 				 plane->index, plane_width, plane_height);
 		}
 		if (ret) {
-			igt_info("Plane %d pipe %d try commit failed, exiting\n", i,
-				 crtc->hardware_pipe);
-			data->num_planes[crtc->hardware_pipe] =3D i;
-			igt_info("Max num planes for pipe %d set to %d\n",
-				 crtc->hardware_pipe, i);
+			igt_info("Plane %d crtc %d try commit failed, exiting\n", i, idx);
+			data->num_planes[idx] =3D i;
+			igt_info("Max num planes for crtc %d set to %d\n", idx, i);
 			/*
 			 * We have now determined max amount of full sized planes, we will just
 			 * keep it in mind and be smarter next time. Also lets remove unneeded =
fbs.
@@ -477,12 +450,24 @@ static int crtc_stress(struct data *data, igt_output_=
t *output,
 			 */
 			igt_plane_set_fb(plane, NULL);
 			cleanup_plane_fbs(data, crtc, i, MAX_PLANES);
+			break;
 		}
=20
-		if (++i >=3D data->num_planes[crtc->hardware_pipe])
+		if (++i >=3D data->num_planes[idx])
 			break;
 	}
=20
+	if (i =3D=3D 0) {
+		igt_warn("Could not commit mode with any plane:\n");
+		kmstest_dump_mode(mode);
+		igt_output_set_crtc(output, NULL);
+		igt_output_override_mode(output, NULL);
+		data->assigned_output[idx] =3D NULL;
+		return -EINVAL;
+	}
+
+	data->mode_applied[idx] =3D true;
+
 	/*
 	 * Always attempt to enable the cursor plane.  First validate it with
 	 * a TEST_ONLY commit: some format/modifier combinations (e.g.
@@ -491,9 +476,10 @@ static int crtc_stress(struct data *data, igt_output_t=
 *output,
 	 * the final actual commit with only overlay planes can succeed.
 	 */
 	for_each_plane_on_crtc(crtc, plane) {
-		if (plane->type =3D=3D DRM_PLANE_TYPE_CURSOR) {
+		if (plane->type =3D=3D DRM_PLANE_TYPE_CURSOR &&
+		    data->cursor_fb[idx].fb_id) {
 			cursor_plane_set_fb(plane,
-					    &data->cursor_fb[crtc->hardware_pipe],
+					    &data->cursor_fb[idx],
 					    cursor_width, cursor_height);
 			if (igt_display_try_commit_atomic(&data->display,
 							  DRM_MODE_ATOMIC_TEST_ONLY |
@@ -538,93 +524,38 @@ static drmModeModeInfo *find_highest_mode(drmModeConn=
ector *connector)
 	return highest_mode;
 }
=20
-typedef drmModeConnector *drmModeConnectorPtr;
-
-static void fill_connector_to_pipe_array(struct data *data,
-					 drmModeRes *mode_resources,
-					 drmModeConnectorPtr *connectors)
-{
-	int pipe =3D 0;
-	int i;
-
-	memset(connectors, 0, sizeof(drmModeConnectorPtr) *
-	       mode_resources->count_connectors);
-
-	igt_info("Got %d connectors\n", mode_resources->count_connectors);
-
-	for (i =3D 0; i < mode_resources->count_connectors; i++) {
-		drmModeConnector *connector;
-
-		connector =3D drmModeGetConnector(data->drm_fd,
-						mode_resources->connectors[i]);
-
-		if (!connector) {
-			igt_warn("could not get connector %i: %s\n",
-				 mode_resources->connectors[i], strerror(errno));
-			continue;
-		}
-
-		if (connector->connection =3D=3D DRM_MODE_CONNECTED) {
-			igt_info("Connector %d connected to pipe %d\n", i, pipe);
-			connectors[pipe] =3D (drmModeConnectorPtr)connector;
-			++pipe;
-			if (pipe =3D=3D IGT_MAX_PIPES)
-				break;
-		} else {
-			igt_info("Connector %d connection status %d\n",
-				 i, connector->connection);
-			drmModeFreeConnector(connector);
-		}
-	}
-}
-
-static void release_connectors(drmModeConnectorPtr *connectors)
-{
-	int i;
-
-	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
-		if (connectors[i])
-			drmModeFreeConnector(connectors[i]);
-	}
-	free(connectors);
-}
-
 static void stress_pipes(struct data *data, struct timespec *start,
 			 struct timespec *end)
 {
 	igt_display_t *display =3D &data->display;
-	int pipe =3D 0;
+	igt_crtc_t *crtc;
+	int stressed_pipes =3D 0;
 	int ret =3D 0;
-	igt_output_t *output;
 	igt_crc_t crc, crc2;
=20
-	for_each_connected_output(&data->display, output) {
-		igt_crtc_t *crtc;
+	for_each_crtc(display, crtc) {
+		int idx =3D crtc->crtc_index;
+		igt_output_t *output =3D data->assigned_output[idx];
=20
-		if (!data->highest_mode[pipe])
+		if (!output || !data->has_mode[idx])
 			continue;
=20
-		crtc =3D igt_crtc_for_pipe(display, pipe);
-		igt_assert_f(crtc, "There is no pipe %s\n", kmstest_pipe_name(pipe));
-
-		igt_assert_f(crtc->n_planes < MAX_PLANES,
-			     "Currently we don't support more than %d planes!",
-			     MAX_PLANES);
-
 		ret =3D crtc_stress(data, output, crtc,
-				  data->highest_mode[pipe]);
+				  &data->highest_mode[idx]);
 		if (ret)
-			break;
+			continue;
=20
-		igt_pipe_crc_start(data->pipe_crc[pipe]);
-		igt_pipe_crc_get_current(data->display.drm_fd, data->pipe_crc[pipe], &cr=
c);
+		igt_pipe_crc_start(data->pipe_crc[idx]);
+		igt_pipe_crc_get_current(data->display.drm_fd, data->pipe_crc[idx], &crc=
);
 		igt_crtc_get_vblank(crtc, DRM_VBLANK_NEXTONMISS);
-		igt_pipe_crc_get_current(data->display.drm_fd, data->pipe_crc[pipe], &cr=
c2);
-		igt_pipe_crc_stop(data->pipe_crc[pipe]);
+		igt_pipe_crc_get_current(data->display.drm_fd, data->pipe_crc[idx], &crc=
2);
+		igt_pipe_crc_stop(data->pipe_crc[idx]);
 		igt_assert_crc_equal(&crc, &crc2);
=20
-		++pipe;
+		++stressed_pipes;
 	}
+
+	igt_assert_f(stressed_pipes > 0, "No pipe could be stressed and CRC check=
ed\n");
 }
=20
 #define MIN_DURATION_SEC 5.0
@@ -656,7 +587,7 @@ static void start_gpu_threads(struct data *data)
 	pthread_mutex_init(&data->gpu_fill_lock, NULL);
=20
 	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
-		if (!data->highest_mode[i])
+		if (!data->has_mode[i])
 			continue;
 		data->gpu_context[i].data =3D data;
 		data->gpu_context[i].pipe =3D i;
@@ -682,7 +613,7 @@ static void stop_gpu_threads(struct data *data)
 	int i;
=20
 	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
-		if (!data->highest_mode[i])
+		if (!data->has_mode[i])
 			continue;
 		igt_info("Stopping GPU thread %d\n", i);
 		data->gpu_thread_state[i] =3D STOPPED;
@@ -721,19 +652,35 @@ static void stop_cpu_threads(struct data *data)
 	}
 }
=20
+static bool crtc_supports_argb_cursor(igt_crtc_t *crtc)
+{
+	igt_plane_t *plane;
+
+	for_each_plane_on_crtc(crtc, plane) {
+		if (plane->type =3D=3D DRM_PLANE_TYPE_CURSOR)
+			return igt_plane_has_format_mod(plane, DRM_FORMAT_ARGB8888,
+							DRM_FORMAT_MOD_LINEAR);
+	}
+
+	return false;
+}
+
 static void create_framebuffers(struct data *data)
 {
-	int i, j;
+	igt_crtc_t *crtc;
+	int j;
 	uint64_t cursor_width, cursor_height;
=20
 	do_or_die(drmGetCap(data->drm_fd, DRM_CAP_CURSOR_WIDTH, &cursor_width));
 	do_or_die(drmGetCap(data->drm_fd, DRM_CAP_CURSOR_HEIGHT, &cursor_height))=
;
=20
-	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
-		if (!data->highest_mode[i])
+	for_each_crtc(&data->display, crtc) {
+		int i =3D crtc->crtc_index;
+
+		if (!data->has_mode[i])
 			continue;
=20
-		if (!data->cursor_fb[i].fb_id) {
+		if (!data->cursor_fb[i].fb_id && crtc_supports_argb_cursor(crtc)) {
 			igt_create_color_fb(data->drm_fd,
 					    cursor_width, cursor_height,
 					    DRM_FORMAT_ARGB8888,
@@ -745,11 +692,12 @@ static void create_framebuffers(struct data *data)
 		for (j =3D 0; j < data->num_planes[i]; j++) {
 			if (!data->fb[i * MAX_PLANES + j].fb_id) {
 				igt_create_color_pattern_fb(data->drm_fd,
-							    data->highest_mode[i]->hdisplay,
-							    data->highest_mode[i]->vdisplay,
+							    data->highest_mode[i].hdisplay,
+							    data->highest_mode[i].vdisplay,
 							    data->format,
 							    data->modifier,
-							    0.0, 1.0, 0.0, &data->fb[i * MAX_PLANES + j]);
+							    0.0, 1.0, 0.0,
+							    &data->fb[i * MAX_PLANES + j]);
 			}
 		}
 	}
@@ -757,22 +705,28 @@ static void create_framebuffers(struct data *data)
=20
 static void destroy_framebuffers(struct data *data)
 {
-	igt_display_t *display =3D &data->display;
+	bool has_fbs =3D false;
 	int i, j;
=20
 	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
-		igt_crtc_t *crtc;
-
-		if (!data->highest_mode[i])
-			continue;
+		if (data->cursor_fb[i].fb_id)
+			has_fbs =3D true;
+		for (j =3D 0; j < MAX_PLANES; j++) {
+			if (data->fb[i * MAX_PLANES + j].fb_id)
+				has_fbs =3D true;
+		}
+	}
=20
-		crtc =3D igt_crtc_for_pipe(display, i);
-		igt_assert_f(crtc, "There is no pipe %s\n", kmstest_pipe_name(i));
+	if (has_fbs) {
+		igt_display_reset(&data->display);
+		igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
+	}
=20
+	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
 		for (j =3D 0; j < MAX_PLANES; j++) {
 			if (data->fb[i * MAX_PLANES + j].fb_id) {
-				igt_plane_set_fb(&crtc->planes[j], NULL);
-				igt_remove_fb(data->display.drm_fd, &data->fb[i * MAX_PLANES + j]);
+				igt_remove_fb(data->display.drm_fd,
+					      &data->fb[i * MAX_PLANES + j]);
 				data->fb[i * MAX_PLANES + j].fb_id =3D 0;
 			}
 		}
@@ -786,8 +740,9 @@ static void destroy_framebuffers(struct data *data)
 static void prepare_test(struct data *data)
 {
 	igt_display_t *display =3D &data->display;
-	int i, j;
-	int num_connectors;
+	igt_output_t *outputs[IGT_MAX_PIPES];
+	igt_crtc_t *crtcs[IGT_MAX_PIPES];
+	int i, j, n_pairs;
 	int num_cpus =3D (int) sysconf(_SC_NPROCESSORS_ONLN);
=20
 	data->number_of_cores =3D min(num_cpus, MAX_CORES);
@@ -797,56 +752,50 @@ static void prepare_test(struct data *data)
 			data->fb[i * MAX_PLANES + j].fb_id =3D 0;
 		data->cursor_fb[i].fb_id =3D 0;
 		data->num_planes[i] =3D -1;
-		data->last_mode[i] =3D NULL;
+		data->has_mode[i] =3D false;
+		data->mode_applied[i] =3D false;
+		data->assigned_output[i] =3D NULL;
+		data->pipe_crc[i] =3D NULL;
 		sem_init(&data->gpu_thread_pause_ack[i], 0, 0);
 	}
=20
-	start_cpu_threads(data);
-	data->mode_resources =3D drmModeGetResources(data->drm_fd);
-	if (!data->mode_resources) {
-		igt_warn("drmModeGetResources failed: %s\n", strerror(errno));
-		return;
-	}
-
-	num_connectors =3D data->mode_resources->count_connectors;
-	num_connectors =3D max(num_connectors, IGT_MAX_PIPES);
-	memset(data->highest_mode, 0, sizeof(drmModeModeInfo *) * IGT_MAX_PIPES);
-	data->connectors =3D
-		(drmModeConnectorPtr *)calloc(sizeof(drmModeConnectorPtr) * num_connecto=
rs, 1);
-	fill_connector_to_pipe_array(data, data->mode_resources, data->connectors=
);
+	n_pairs =3D igt_assign_crtcs_for_outputs(display, outputs, crtcs,
+					       IGT_MAX_PIPES);
+	igt_require_f(n_pairs > 0, "No valid CRTC/output pairs found\n");
=20
-	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
-		drmModeConnector *connector =3D (drmModeConnector *)data->connectors[i];
-		igt_crtc_t *crtc;
+	for (i =3D 0; i < n_pairs; i++) {
+		igt_output_t *output =3D outputs[i];
+		igt_crtc_t *crtc =3D crtcs[i];
+		int idx =3D crtc->crtc_index;
+		drmModeConnector *connector =3D output->config.connector;
+		drmModeModeInfo *best;
+		int non_cursor_planes;
=20
-		if (!connector)
+		if (!connector || !connector->count_modes)
 			continue;
=20
-		if (!data->highest_mode[i]) {
-			if (connector->count_modes)
-				data->highest_mode[i] =3D find_highest_mode(connector);
-		}
-		igt_assert(data->highest_mode[i]);
-
-		crtc =3D igt_crtc_for_pipe(display, i);
-		if (!crtc)
+		best =3D find_highest_mode(connector);
+		if (!best)
 			continue;
=20
-		if (data->highest_mode[i]) {
-			igt_info("Using mode: \n");
-			kmstest_dump_mode(data->highest_mode[i]);
-			data->pipe_crc[i] =3D igt_crtc_crc_new(crtc, IGT_PIPE_CRC_SOURCE_AUTO);
-		} else
-			data->pipe_crc[i] =3D NULL;
+		data->highest_mode[idx] =3D *best;
+		data->has_mode[idx] =3D true;
+		data->assigned_output[idx] =3D output;
+		igt_info("Using mode on %s (pipe %s):\n",
+			 igt_output_name(output), igt_crtc_name(crtc));
+		kmstest_dump_mode(&data->highest_mode[idx]);
=20
-		if (data->num_planes[i] =3D=3D -1)
-			data->num_planes[i] =3D crtc->n_planes;
+		data->pipe_crc[idx] =3D igt_crtc_crc_new(crtc, IGT_PIPE_CRC_SOURCE_AUTO)=
;
+		non_cursor_planes =3D crtc->n_planes -
+			igt_crtc_count_plane_type(crtc, DRM_PLANE_TYPE_CURSOR);
+		data->num_planes[idx] =3D min(non_cursor_planes, MAX_PLANES);
=20
-		igt_info("Max number of planes is %d for pipe %d\n",
-			 data->num_planes[i], i);
+		igt_info("Max number of planes is %d for crtc %d\n",
+			 data->num_planes[idx], idx);
 	}
=20
 	create_framebuffers(data);
+	start_cpu_threads(data);
=20
 	if (intel_gen(intel_get_drm_devid(data->drm_fd)) > 9)
 		start_gpu_threads(data);
@@ -866,14 +815,16 @@ static void finish_test(struct data *data)
=20
 	for (i =3D 0; i < IGT_MAX_PIPES; i++) {
 		data->num_planes[i] =3D -1;
-		data->last_mode[i] =3D NULL;
-		if (data->pipe_crc[i])
+		data->has_mode[i] =3D false;
+		data->mode_applied[i] =3D false;
+		data->assigned_output[i] =3D NULL;
+		if (data->pipe_crc[i]) {
 			igt_pipe_crc_free(data->pipe_crc[i]);
+			data->pipe_crc[i] =3D NULL;
+		}
 	}
=20
 	stop_cpu_threads(data);
-	release_connectors(data->connectors);
-	drmModeFreeResources(data->mode_resources);
 }
=20
 struct data data =3D {
@@ -925,5 +876,6 @@ int igt_main() {
=20
 	igt_fixture() {
 		igt_display_fini(&data.display);
+		drm_close_driver(data.drm_fd);
 	}
 }
--=20
2.98.0.rc1.299.g237ac43ce3-goog

