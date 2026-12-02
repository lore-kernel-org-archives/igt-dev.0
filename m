Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11682606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=h1sQy3SA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6FBD10E259;
	Wed,  2 Dec 2026 16:23:21 +0000 (UTC)
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9AC210E259
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 16:22:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796228536; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=k8MvYdkYFXcbxG9unJunp8daNj5VApSdi7GmSUWTIch4lhpddNYn0u9yCsmbL8uU08+wsbLeizYagM2Ca6N2e/GxSSvXryUau1P/izQbexNqIfbDyDEb1pUll3cmgZe+CVyj+38Mh5zw/0VHb+ti3D9ech4eQyqa905ZBzORKM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796228536;
 h=Content-Type:Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc;
 bh=0NKbULm7GpxDENHs2l3g7Rg+Av7DwODJ9DGVzcUREW4=; 
 b=eZPhVOl2z16YKxIOBf8y+JwwFer7u1eDa2DhM2JucGsyKys3Zh/Nq8EYq4oHylGYQNe4NiZ/llk/rXIt62Ar0QQsGSqqwl3sfwA8lUJV3pzbICp0TbC2ACYjk1wHu7VxZiuVx0BMcWKz1HDmqXnjtRHSAMYAQdvlysGMkxEnNQ0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=simon.zeni@collabora.com;
 dmarc=pass header.from=<simon.zeni@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=h1sQy3SAFJ9CuylK6udkkpdnrqGrVuJ4MQQwCKXCvz2QIig0gatERImDHmgGnWIr34+hc0gLAJvolOeYg/7NLVwrFm7+Ubn8MvK2KNMIVURAmRMQf21UzhDRhVa43ACp263hcyRqBnnhzY4yQESmlAzKUdYRiYTPz3xcIUywM+M=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=0NKbULm7GpxDENHs2l3g7Rg+Av7DwODJ9DGVzcUREW4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796228532754108.80967051801713; 
 Wed, 2 Dec 2026 08:22:12 -0800 (PST)
Message-ID: <ebb261a9-5fdc-4415-a6c9-ef4d3ec4da3c@collabora.com>
Date: Wed, 2 Dec 2026 11:22:10 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v2 1/3] drm_uapi/fourcc: sync with drm-next 601c30449
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 igt-dev@lists.freedesktop.org
References: <20261126195103.53198-1-simon.zeni@collabora.com>
 <nakh6ourw42ochojlcecex7mke2z4towicltheunltzughoxyi@wvwde7yan4ur>
Content-Language: en-US
From: Simon Zeni <simon.zeni@collabora.com>
Organization: Collabora
In-Reply-To: <nakh6ourw42ochojlcecex7mke2z4towicltheunltzughoxyi@wvwde7yan4ur>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kamil,

I will send a v3 later today with the change to the commit title and a 
proper cover letter. I tested these changes with a patch to the VKMS 
driver that I sent to the dri-devel mailing list, I'll make the link 
between the two contributions.

Cheers,

Simon

On 12/2/26 9:06 AM, Kamil Konieczny wrote:
> Hi simon.zeni,
> On 2026-11-26 at 14:50:57 -0500, simon.zeni@collabora.com wrote:
> 
> one nit:
> 
> [PATCH i-g-t v2 1/3] drm_uapi/fourcc: sync with drm-next 601c30449
> 
> It should be s/drm_uapi/drm-uapi/
> 
> No need for resend, you can correct it in v3 or at merge time.
> Btw I can merge it beforehand, then will you resend rest?
> 
> Also, it could help to create cover letter and add there
> few devs on cc, for example:
> 
> Cc: Karthik B S <karthik.b.s@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Petri Latvala <adrinael@adrinael.net>
> Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
> 
> Also add a contex how did you tested this and/or if any kernel
> changes are needed.
> 
> Regards,
> Kamil
