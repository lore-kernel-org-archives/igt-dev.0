Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BB8606CFF4
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 17:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HKDzhfNY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B56810E7DE;
	Tue,  8 Dec 2026 17:46:21 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14EF210E7E4
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 17:45:14 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-55c5b6584ceso112051cf.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 09:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751913; cv=none;
 d=google.com; s=arc-20260327;
 b=WeekrE6k1+0fSZMWk4Tr4gda+A1z7pey7AC02sf+KH9RbfMcgF63Ev/PHSsfgVjnRn
 OMWbImvFcURizziPh9lBxfEKW7m6KIfpbQe9hDcSeCBFH6R6SxXXCuQTLOaJa6IOhQtP
 0qHeR11AG/V/JEKj9z9QsMVL9JdoHBZOMDP6ZRLl36W9aSD3hCDYqTBZahEaGbKEYwSl
 JCcGy6lrpCckvN2y42XbfFQ8XxhAI7mz7o0ohBoF0zaJqg6LGIEhMkYu2uU7YaF8+2R1
 w1WWI1RmtAs8Wyxwp3jMe2moOpXmChNqKDd6LQ3gnQdx6C+6XbYnbDjoCOiB0VCWKEFX
 d0wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=sA5psn6b1tnox1M1dOLqaCB9ENmUZ0YQBgJu6Td+/co=;
 fh=J2mjpJUvl5jLH0AivdAjanrzlPtWXkqGl5Pz1oBjoT8=;
 b=cQqvWPshbV/Y6zJf6Jvchn41zevHhNpaW4VbIHeZehJCkS7rMmURGw4vqFHnl2bIPG
 Kz6QbEFXO8LbON2AmI9p4psPc5I0rGf8Yx9uj+vSe76Un8S3ezRT/EigqKGKtpeXRw/e
 SnIwpnrVZLfX9AGlQah3ljZEoNBw9JEIC+wZNg6N4PpxnFj9TJCObd6/qlxjG5H8/2QV
 o3w9ah4FtJiLjpoljzLtJze8G8T5fPqGjpDDgs5Kq5xmnQ9It35yDkL9/XOVdwckLy8M
 WNT29xCgArIpxM00XoGImXA4GC+4yW56qkiOl4J1yeKjvpGyttgKmh+hb/uRkkOIHmSs
 liqg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796751913; x=1797356713;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sA5psn6b1tnox1M1dOLqaCB9ENmUZ0YQBgJu6Td+/co=;
 b=HKDzhfNYkqaZdK+4CeKZmpZJ+Q72HvkB3+bLqqfBJy0Bgwn72dqHASKG9MwACcNvJA
 mvQTFh1371alkbq6/6H3lA//DvkCx5ItWdEdtOsyzzn/0zcAhNkm/st0tCcrFr/6QQYe
 UnJ+ooELWcmvsxj5NzgQnDQda+7uUv3jp3G5wvC3DK+OaNsrTetjCTyZGLJirUWYIgS4
 t8PnE8YHcVAY2BDK6l8ASNx3XgPvW2zGV3MAfzLFxjHo8Ys431os4VY25xda2qUJ88jQ
 6DYXjPMAXBxZ6S4Gtb6hI6or2pIOojz3NN+okbqEVkK7w8oID8nS72BSlCtI6f7Fv8k/
 4DKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751913; x=1797356713;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sA5psn6b1tnox1M1dOLqaCB9ENmUZ0YQBgJu6Td+/co=;
 b=NxMF+KeX4BNXL6bCHqwHDeGxEZXbXxDMVB6cnSOVyzIwpsfUL+le2yOHaSkTTNhyAv
 r1865e3uJIN6CVAPp3H1cLigfcGVy9IcfEnqpxmXODQKAbnj5YTmiiydnRXoCpy3Ukh1
 hQfFkxTXyW3hI1g5DC1npU13ei6ycj8+e5BZfh1ro5wsPLyApASrl8OoHukUp5/bLlz7
 7hy+SpCBigAFZjqrJ9rJl7bGWjNENQxx8BnagTkqOUULE/EuzrD+cd0lJr+0PTeDTjVS
 +Jskzr/P3di+TyrJenKjZp8Dy5I1MaKvvXbS9793RBqUqYojs6l40qS1RhGNYw46597S
 BJrA==
X-Gm-Message-State: APuU4Z/RyF3zUinuzlLQzE7LxkvdfIPmEcrf/eojVRiyiuWNNthb0hFD
 kvb7tvHUS2OTcFb8cdy6xGz3/caBlSaDQ1e+3XOW5X3DWL4oplm2ksZDvpHeZhnIcAZHDfsMq9b
 1FqJpu7wki/AoPtNc/6SRsETkxTeYFKVWz3S9DQgq
X-Gm-Gg: AZFdTZd3sUEUmu1MiCF320X2yervIs/QAn/We5BsZo2bmbhbv4yEHzen0D+dLkSIST9
 Hz65l02viae7VLJwCa2oQK4dr5Kajtt+4TQq/qukoopZdrA3jbbqP31q5cGy2mNuHtp073EnwXw
 RyQ1vLmZXAaTyE3jRIVVasVi26Sq7T5Y3oFuCQN+EGzzmeMwl24y6vhUAwcCby4crwYuYH5x/ZO
 1zPSeMk19WBVGhb3UqP2yn5pAGsev23mf4wfoVeqmoZlEKyRond41LtC7OtWURCoh8aPs+odfqq
 Cnt7K/YX/bhpILiHrEyNaenGbs73fzcYPQF00+CLvAEkkf70fsk3wLGIfjkYGhuFQ76fbWveg1C
 riDTjt5DbprXk9Z8NktllIMuQVfzqYSGMWl6OrnUIGBxZoSERd37oEQh4c0jqctloHvGMvfvTxK
 sfMP6mMCsalIRb
X-Received: by 2002:ac8:690e:0:b0:55d:3648:a0f9 with SMTP id
 d75a77b69052e-55e3896b0efmr188890261cf.14.1796751912094; Tue, 08 Dec 2026
 09:45:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205040312.350521-1-gildekel@google.com>
 <20261205040312.350521-2-gildekel@google.com>
In-Reply-To: <20261205040312.350521-2-gildekel@google.com>
From: Mark Yacoub <markyacoub@google.com>
Date: Tue, 8 Dec 2026 12:44:58 -0500
X-Gm-Features: Aa3M54qAh9Pv5F-NyVkSoBuppPsAHx1SglKouTU2TtF-ACAo2FunumCsQeDGKDU
Message-ID: <CAC0gqY5JigiCj8HtLRiZW5mX+X7a3n4RJHJUkaKNiz57RJstwA@mail.gmail.com>
Subject: Re: [PATCH i-g-t v4 1/2] lib/igt_kms: Skip non-scanout connectors
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, 
 Melissa Wen <mwen@igalia.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Alex Hung <alex.hung@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 11:03=E2=80=AFPM Gil Dekel <gildekel@google.com> wro=
te:
>
> igt_output_is_connected() trusts connector status and mode count alone,
> assuming every DRM_MODE_CONNECTED connector with modes is a scanout
> display. That breaks when a driver exposes a non-scanout connector, such
> as a writeback connector or a non-scanout DRM_MODE_CONNECTOR_VIRTUAL
> endpoint alongside physical outputs: generic KMS tests select that
> connector and fail their first modeset with -EINVAL because no
> destination buffer is attached. For example, Qualcomm's downstream msm
> SDE driver exposes its writeback output as an always-connected VIRTUAL
> connector alongside physical eDP and DP connectors.
>
> Commit 321448df7fc9 ("lib/igt_kms: Do not treat writeback and virtual
> connectors as connected") skipped all virtual connectors:
> https://lore.kernel.org/igt-dev/20260819190740.1392859-1-markyacoub@googl=
e.com/
> That broke VKMS, which only exposes virtual connectors, and was
> reverted:
> https://lore.kernel.org/igt-dev/20260828-vkms_virtual_output_fix-v1-1-789=
718f4cb00@igalia.com/
>
> In igt_display_reset_outputs(), classify each output via standard KMS
> uAPI:
> - DRM_MODE_CONNECTOR_WRITEBACK connectors, and any connector exposing
>   WRITEBACK_FB_ID, are marked non_scanout_sink.
> - Devices with only virtual connectors (VKMS, virtio-gpu, vmwgfx) skip
>   probing (0 extra ioctls) and keep all virtual connectors as displays.
> - Physical-only drivers (i915, xe, amdgpu, nouveau, upstream msm) also
>   skip probing (0 extra ioctls).
> - Only when a connected VIRTUAL connector coexists with physical
>   connectors on the same device, test-commit (DRM_MODE_ATOMIC_TEST_ONLY)
>   a linear XRGB8888 primary plane on each compatible CRTC once during
>   igt_display_reset_outputs(), marking non_scanout_sink only if every
>   CRTC rejects it. If atomic is unavailable or the caller is not DRM
>   master (-EACCES), keep the connector.
>
> igt_output_is_connected() skips outputs with non_scanout_sink set, while
> writeback tests (kms_writeback, kms_colorop) walk for_each_output()
> directly and still find writeback connectors.
One side effect worth mentioning in the commit message:
for_each_disconnected_output() is just !igt_output_is_connected(), so
these connectors now show up there too. For example, kms_properties
connector-properties-atomic now runs on Virtual-1/Virtual-2 as
disconnected outputs. That passes on our device, and I think it's
fine, but it's good to call out.

Also, tests that walk the raw drmModeRes connector list with
kmstest_get_connector_config() (kms_flip, testdisplay, kms_3d) still
pick these connectors. That doesn't have to be in this series, but
could you mention it as a known follow-up?
>
> Cc: Karthik B S <karthik.b.s@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Melissa Wen <mwen@igalia.com>
> Cc: Louis Chauvet <louis.chauvet@bootlin.com>
> Cc: Alex Hung <alex.hung@amd.com>
> Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> Cc: Mark Yacoub <markyacoub@google.com>
> Assisted-by: Claude:claude-fable-5.2
> Signed-off-by: Gil Dekel <gildekel@google.com>
> ---
>
> Notes:
>     v4:
>     - No code changes; rebased on master.
>     - Reframed commit message around non-scanout connectors in general,
>       with downstream msm SDE as an example; expanded Cc list.
>     v3:
>     - Split kms_setmode changes into patch 2/2 (Jani).
>     - Use for_each_output() in igt_display_reset_outputs() (Jani).
>     - Clarify driver motivation and zero-ioctl CI path in commit
>       message (Jani).
>     v2:
>     - Replace custom libdrm dumb-buffer probing with an
>       igt_display_t/igt_fb TEST_ONLY probe.
>
>  lib/igt_kms.c | 86 +++++++++++++++++++++++++++++++++++++++++++++++++--
>  lib/igt_kms.h |  8 +++--
>  2 files changed, 88 insertions(+), 6 deletions(-)
>
> diff --git a/lib/igt_kms.c b/lib/igt_kms.c
> index 9c4c9b8ff..2866cbc82 100644
> --- a/lib/igt_kms.c
> +++ b/lib/igt_kms.c
> @@ -2839,6 +2839,7 @@ void igt_display_reset(igt_display_t *display)
>
>  static void igt_fill_plane_format_mod(igt_display_t *display, igt_plane_=
t *plane);
>  static void igt_fill_display_format_mod(igt_display_t *display);
> +static int igt_atomic_commit(igt_display_t *display, uint32_t flags, voi=
d *user_data);
>
>  static bool igt_crtc_has_valid_output(igt_crtc_t *crtc)
>  {
> @@ -2899,6 +2900,53 @@ static void igt_handle_spurious_hpd(igt_display_t =
*display)
>         dump_connector_attrs();
>  }
>
> +static bool connector_type_is_physical(uint32_t connector_type)
> +{
> +       return connector_type !=3D DRM_MODE_CONNECTOR_VIRTUAL &&
> +              connector_type !=3D DRM_MODE_CONNECTOR_WRITEBACK;
> +}
> +
> +/* Probe whether a VIRTUAL connector accepts a primary-plane scanout mod=
eset. */
> +static bool virtual_output_can_scanout(igt_display_t *display,
> +                                      igt_output_t *output)
> +{
> +       drmModeModeInfo *mode =3D igt_output_get_mode(output);
> +       struct igt_fb fb;
> +       igt_crtc_t *crtc;
> +       int ret =3D -ENODEV;
> +
> +       if (!display->is_atomic || !mode ||
nit: igt_output_get_mode() never returns NULL (it returns either the
override mode or config.default_mode), so the !mode check can go.

> +           igt_create_fb(display->drm_fd, mode->hdisplay, mode->vdisplay=
,
> +                         DRM_FORMAT_XRGB8888, DRM_FORMAT_MOD_LINEAR, &fb=
) <=3D 0)
> +               return true;
> +
> +       for_each_crtc(display, crtc) {
> +               igt_plane_t *primary, *orig_ref;
> +
> +               if (!(output->config.valid_crtc_index_mask &
> +                     (1 << crtc->crtc_index)))
> +                       continue;
> +
> +               igt_output_set_crtc(output, crtc);
> +               primary =3D igt_output_get_plane_type(output,
> +                                                   DRM_PLANE_TYPE_PRIMAR=
Y);
> +               orig_ref =3D primary->ref->ref;
> +               igt_plane_set_fb(primary, &fb);
nit: a one-line comment on why orig_ref is saved would help the next
reader. igt_plane_set_fb() moves the global plane ref to this CRTC,
and the probe puts it back afterwards.

> +               ret =3D igt_atomic_commit(display,
> +                                       DRM_MODE_ATOMIC_TEST_ONLY |
> +                                       DRM_MODE_ATOMIC_ALLOW_MODESET,
> +                                       NULL);
> +               igt_plane_set_fb(primary, NULL);
> +               igt_plane_set_crtc(orig_ref, orig_ref->crtc);
> +               igt_output_set_crtc(output, NULL);
> +               if (!ret || ret =3D=3D -EACCES)
> +                       break;
> +       }
> +
> +       igt_remove_fb(display->drm_fd, &fb);
> +       return !ret || ret =3D=3D -EACCES;
> +}
> +
>  /**
>   * igt_display_reset_outputs:
>   * @display: a pointer to an initialized #igt_display_t structure
> @@ -2908,9 +2956,11 @@ static void igt_handle_spurious_hpd(igt_display_t =
*display)
>   */
>  void igt_display_reset_outputs(igt_display_t *display)
>  {
> +       igt_output_t *output;
>         igt_crtc_t *crtc;
>         int i;
>         drmModeRes *resources;
> +       bool has_physical =3D false;
>
>         /* Clear any existing outputs*/
>         if (display->n_outputs) {
> @@ -2937,9 +2987,10 @@ void igt_display_reset_outputs(igt_display_t *disp=
lay)
>                      display->n_outputs);
>
>         for (i =3D 0; i < display->n_outputs; i++) {
> -               igt_output_t *output =3D &display->outputs[i];
>                 drmModeConnector *connector;
>
> +               output =3D &display->outputs[i];
> +
>                 /*
>                  * We don't assign each output a pipe unless
>                  * a CRTC is set with igt_output_set_crtc().
> @@ -2963,9 +3014,38 @@ void igt_display_reset_outputs(igt_display_t *disp=
lay)
>          * display. */
>         igt_display_reset(display);
>
> -       for_each_crtc(display, crtc) {
> -               igt_output_t *output;
> +       /* Classify non-scanout sinks before igt_output_is_connected() be=
low. */
> +       for_each_output(display, output) {
> +               drmModeConnector *c =3D output->config.connector;
>
> +               if (c && connector_type_is_physical(c->connector_type)) {
> +                       has_physical =3D true;
> +                       break;
> +               }
> +       }
> +
> +       for_each_output(display, output) {
> +               drmModeConnector *c =3D output->config.connector;
> +
> +               if (!c)
> +                       continue;
> +
> +               if (c->connector_type =3D=3D DRM_MODE_CONNECTOR_WRITEBACK=
 ||
> +                   output->props[IGT_CONNECTOR_WRITEBACK_FB_ID]) {
> +                       output->non_scanout_sink =3D true;
> +               } else if (c->connector_type =3D=3D DRM_MODE_CONNECTOR_VI=
RTUAL &&
> +                          has_physical &&
> +                          c->connection =3D=3D DRM_MODE_CONNECTED &&
> +                          c->count_modes) {
> +                       output->non_scanout_sink =3D
> +                               !virtual_output_can_scanout(display, outp=
ut);
> +                       if (output->non_scanout_sink)
> +                               igt_info("%s: not a scanout sink, not use=
d as a display\n",
> +                                        output->name);
> +               }
> +       }
> +
> +       for_each_crtc(display, crtc) {
>                 if (!igt_crtc_has_valid_output(crtc))
>                         continue;
>
> diff --git a/lib/igt_kms.h b/lib/igt_kms.h
> index 29a4e96fc..924499f35 100644
> --- a/lib/igt_kms.h
> +++ b/lib/igt_kms.h
> @@ -514,6 +514,7 @@ typedef struct {
>         struct kmstest_connector_config config;
>         char *name;
>         bool force_reprobe;
> +       bool non_scanout_sink;
>         igt_crtc_t *pending_crtc;
>         bool use_override_mode;
>         drmModeModeInfo override_mode;
> @@ -670,14 +671,15 @@ void igt_wait_for_vblank_ts_seq(igt_crtc_t *crtc, u=
int64_t *ts_ns, unsigned int
>   * igt_output_is_connected:
>   * @output: #igt_output_t to check.
>   *
> - * Returns: True if given @output's connection status is CONNECTED,
> - * else False.
> + * Returns: True if given @output is a scanout sink whose connection
> + * status is CONNECTED, else False.
>   */
>  static inline bool igt_output_is_connected(igt_output_t *output)
>  {
>         /* Something went wrong during probe? */
>         if (!output->config.connector ||
> -           !output->config.connector->count_modes)
> +           !output->config.connector->count_modes ||
> +           output->non_scanout_sink)
>                 return false;
>
>         if (output->config.connector->connection =3D=3D DRM_MODE_CONNECTE=
D)
> --
> Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display
>
Reviewed-by: Mark Yacoub <markyacoub@google.com>
