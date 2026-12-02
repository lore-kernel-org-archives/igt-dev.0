Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEBD606A325
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:41 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2C5B10E452;
	Wed,  2 Dec 2026 10:02:40 +0000 (UTC)
Received: from coelho.fi (coelho.fi [88.99.146.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3E71112077
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 10:01:38 +0000 (UTC)
Received: from 91-155-0-27.elisa-laajakaista.fi ([91.155.0.27]
 helo=[192.168.100.138])
 by coelho.fi with esmtpsa (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.98.2) (envelope-from <luca@coelho.fi>)
 id 1xYh9T-00000005pBj-0KvQ; Wed, 02 Dec 2026 12:01:36 +0200
Message-ID: <872013136b1ae1ba1e8d01428cb979e543b8ee61.camel@coelho.fi>
From: Luca Coelho <luca@coelho.fi>
To: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 igt-dev@lists.freedesktop.org
Date: Wed, 02 Dec 2026 12:01:39 +0200
In-Reply-To: <20261130164052.1483587-1-juhapekka.heikkila@gmail.com>
References: <20261130164052.1483587-1-juhapekka.heikkila@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Subject: Re: [PATCH i-g-t] tests/kms_plane_scaling: fix two plane commit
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

On Mon, 2026-11-30 at 18:40 +0200, Juha-Pekka Heikkila wrote:
> Use try-commit for testing if two plane max scale test is accepted.
> In case like joiner in use ddb limits maybe different on different
> combinations hence don't fail when commit is not accepted for two
> plane case.
>=20
> Signed-off-by: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
> ---
>  tests/kms_plane_scaling.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/tests/kms_plane_scaling.c b/tests/kms_plane_scaling.c
> index df33b7403..a698f4fa8 100644
> --- a/tests/kms_plane_scaling.c
> +++ b/tests/kms_plane_scaling.c
> @@ -797,6 +797,13 @@ check_one_scale_max_crc(data_t *d, igt_crtc_t *crtc,=
 igt_output_t *output,
>  =09=09/* Both planes scaled at once, each into its own band. */
>  =09=09scale_plane_set(plane, a, rot, a->dst_scaled, 0, 0);
>  =09=09scale_plane_set(overlay, a, rot, a->dst_scaled, ox, oy);
> +=09=09if (!scale_try_commit(display)) {
> +=09=09=09/* e.g. 64bpp on joiner b+c, which share one dbuf slice pair */
> +=09=09=09igt_info("Primary and overlay %s don't fit together "
> +=09=09=09=09 "unscaled, skipping two plane steps\n", a->name);
> +=09=09=09igt_plane_set_fb(overlay, NULL);
> +=09=09=09continue;
> +=09=09}
>  =09=09igt_display_commit2(display, COMMIT_ATOMIC);
>  =09=09igt_pipe_crc_collect_crc(pipe_crc, &both_ref_crc);
>=20

Hi JP,

I checked the logs from our CI with Claude's help and they seem to
match your analysis.  Pipes B and C share the S3+S4 dbuf slices, so
after the cursor reservation, each pipe has 924 blocks left for the
planes, but the two unscaled 64bpp planes need 962.

The fix looks good to me:

Reviewed-by: Luca Coelho <luciano.coelho@intel.com>

--
Cheers,
Luca.
