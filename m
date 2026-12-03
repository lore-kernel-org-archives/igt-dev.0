Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F018606A6A4
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=emersion.fr header.i=@emersion.fr header.a=rsa-sha256 header.s=protonmail2 header.b=QMGcL1Qb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C376112AD2;
	Thu,  3 Dec 2026 17:03:24 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D33FF112AA9
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 17:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emersion.fr;
 s=protonmail2; t=1796316794; x=1796575994;
 bh=kwlLrpZ4vM+27lXbAjBroV0H7nT+ZHaGBA4Af0EqqD8=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=QMGcL1QbqZ2S9taDXEvVWM6yPC2ob9oKCgjoYNs8gVcDer4qxtic7xOTBoQNXuUew
 ZBgoysDs5WOaBK+E6X1EeTanePk5Gj2LiFG47kjcDC9NqPUX72iYaFP78bekhJCOpP
 xQ8pR6RJlhrUQag76C7mtaashTxKGwsYB0Q7CmaKPTG9D3rqiypvVSXxCCM9TqXEl3
 Xm6TsEUV0ZVY//rMpbf1hJE7QzsOPNUmvw7RM1HSXXBniVl0MX/SEjP1dn8A1KinLE
 J+deVij5MkL4nS18njWKtiJlg+dJHmAFEcmVsIn9sncTH7q8ODO3Fib7L/PMM9NYDT
 TEVJ3Gy8iX6UA==
Date: Thu, 03 Dec 2026 16:53:10 +0000
To: Gil Dekel <gildekel@google.com>
From: Simon Ser <contact@emersion.fr>
Cc: igt-dev@lists.freedesktop.org, Jani Nikula <jani.nikula@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>,
 Mark Yacoub <markyacoub@google.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Ryszard Knop <ryszard.knop@intel.com>
Subject: Re: [PATCH v2 1/2] lib/igt_hdr: switch to libdisplay-info for EDID
 parsing
Message-ID: <6y8bG0hTiqlvTiUgwCaRJKF2QrtZ6ImM5DYm7-o7LnRwIryGKc70nVtK4AFNPAGE6FtNZ6EMXj_oTdJRM-JVYkGMCaeqy9-MNwUAWaJrJ28=@emersion.fr>
In-Reply-To: <CA++eeRNy4W7NuFXWwi1PX32a1toc5VZ8zYixv=MUEGtd1tOH_A@mail.gmail.com>
References: <20261126100201.606756-1-contact@emersion.fr>
 <CA++eeRNy4W7NuFXWwi1PX32a1toc5VZ8zYixv=MUEGtd1tOH_A@mail.gmail.com>
Feedback-ID: 1358184:user:proton
X-Pm-Message-ID: 697780cccc527460109cac8605e7af56996aa15c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, December 1st, 2026 at 21:26, Gil Dekel <gildekel@google.com> wr=
ote:

> On Thu, Nov 26, 2026 at 10:02:12AM +0000, Simon Ser wrote:
> > +=09info =3D di_info_parse_edid(edid_blob->data, edid_blob->length);
> > +=09if (!info) {
> > +=09=09igt_warn("Failed to parse EDID for output %s\n", output->name);
> > +=09=09return ret;
> > +=09}
>=20
> This returns early without calling drmModeFreePropertyBlob(edid_blob).
> Jumping via goto out (placed right before drmModeFreePropertyBlob)
> would keep the cleanup in one place.

Oh, good catch! Fixed in v3.
