Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4682B606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 15:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L4fKscxo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA71B112744;
	Wed, 16 Dec 2026 15:46:34 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6F77112A13
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 15:45:25 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-54492d8a988so1801cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 07:45:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435925; cv=none;
 d=google.com; s=arc-20260327;
 b=fFgS0deN/fmvpU8BtMdB+amR5OxxSnlYRhNGVN2P0GYoXnHslZ+J1h9JvjnECSdo2a
 tMLzYQV1IqXPWchB9WRaAASmhTwlLYjCkyBEi3MYxAb4y/QYG2yaEWhmdciFYJeFq9hF
 75cmbrugdXZjEgvJvThjIeHin7pVVMK4X0t+T9DEBFA95m5Krmh2YCEtQEpJiYqLICWR
 kwIrbuFyvFqb2pPvQwUuP/rtktx8YexweKB6cJjJ6VG2LmtWKJ9kZjeyJClWsHIiYnlQ
 SyEo8g1EsiUSnMcBlg5i2wjG4gCnLAGnvOImAjJGBbozdXwY7wLdV2mj/fktqvmlFLYy
 1I0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=her8HSwBZf/sBeI5BAfpWnPhEHahyXSiQO4/AL2NqW4=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=TZ84cM+RRhOXc/KF6L6hqGtFc1pFciXmC35BCGFwr7SgPv2jFTSyEULH9iHMNKLDIT
 frhaZt9RJn02LUI1q9WAiasLjGm3C95Cp2bUjNkUg9TTk26bdhfeoTV/3hgWydf70L/1
 2ZTXpC2vFcOu3mHS883HDd4RBSv1EoVuvt3E6R7zd3hgSvandp+rhN9zr9O+47PjKmou
 lRPQds6IWHe5ca8ZrNEb4xOMTuavENrBkERJp1uH5MtrTfVAOdYGd3n8t37aVCxgfoTV
 63TYDrvnt1+5EoCZfnTHy7XkbDUp4GGLonQ45TQim4GXCxjv45I39OyB5rdUX+y2zJWI
 ysNA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797435925; x=1798040725;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=her8HSwBZf/sBeI5BAfpWnPhEHahyXSiQO4/AL2NqW4=;
 b=L4fKscxo6IA79rWwu8rwrnX2vLi/YRtHBsdgm4BDMeG3TBJlwQGzfNeIpcM4OaCAG7
 e/ZNaN3eVsm3Hqnb/mD4mWbHpGeYmWG0RVOpI6Yp9jjE+QlS6OyAJ8gxC5XcBo1qGfqE
 wtntdM59KugEPuqnv4HuDA6JH9vWMfDI8xH7aMwlzgW9mvtlFfY5CXMMse6q6nVmgC2P
 b5JhIS8Q7wDbLMEla8wkVYVo/cd63VKLBSdYfBKTg1MsWQHpTyu0vVyy44WKtbXbldvj
 OZb2bJOf/tfIJBFAsPECFlq1eHbz2R4uY6wYjEQcksVYgD3KqSWZ6TlQ9Pr5eKxu8Le9
 WNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435925; x=1798040725;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=her8HSwBZf/sBeI5BAfpWnPhEHahyXSiQO4/AL2NqW4=;
 b=bydnE699O09xIyNDFNdRi41kxidQm2adhqdq7AYSBmPxW8N41ItzxWdCGiT1XcV4mz
 LxV+Ktxd9dKF06uwwK8F0K5vqENNqQHGx5iRcp9Mnko2m1nN47Nx5BT+bsQ5JmiEHjLN
 fLRdmIz+hHMS16vl+Z15lEXN+ZMrBoqyqokmE/c7LgT3HdrkZWFN28FQYXTfICOOG6rR
 rPM/Xf4mxMfXTEejs0ZRQzIsj34Cq1DCZg55EmcKNBLCpqeELZvR1fwnUp+I+FOTaTvS
 DGvsIAAsTctCDHdn7chbzYwalhx6dMg0rRgJD9ASMbpPCWqy8xZ/kvkoCrQ3cXTKyKjV
 DqYA==
X-Gm-Message-State: AB4q+uHPkIjps3/mlTQXhgclTBamf1zt1YXiOf8prM2RlKcMqwdsDTLR
 zm/Lk+V43UjVOqt5Z1Ce1P3PYvrKSZ7nAVERrcZt88hzZCYjTzqCT9YNJcoDTGP1qemj4ELQaLV
 PU2PAsK+I1XrOcvkQbvxrc76YCLbQhYevpUiyGwM1
X-Gm-Gg: AZFdTZfpyzueouZ5Tz/UeIDGRqeL9FcgjliFyytmZaKnSXd9wOr0VNqa3ZNgbuS3hR6
 ATUSeukvS0NF4sYO7l6yRQaB8PIlD87FdD0wa68Z605JFvYuObMk2ko7jXR1+uLbftOZl6S/aG8
 M8saWMTjj8vaYH1b3B3gJgVRboOaXrLb0betB2DfuOORAfrZpjAUXPV2PkJ95xcJy5RKSegZX6o
 d/9GxGzi85wU3pprEHArR/LuK3S8cTN6grWJqW3WuYouQg+JH14t6he/r07+VtczjTQQBfg5A08
 mRHX6DNfPdOcyddfAigPMfldnEpl4RPwdDLPhikG7VG2nEe/b8I9es5wqVDV7S8PwRJ8RTRj5MD
 VkGZ2JLQoeFqOHvVfjBkIe6/Pt5Glgo+lj/CcjFD49LeFg8aYrUlEVsV/bDQKoj4KrLEU10sT6D
 uA4UYv5g/s3rSwSmnqUz0YbACbSHkKchY3NZcHUqze1MYp1699TxcxsuPgV6MdV+8=
X-Received: by 2002:a05:622a:4ccc:b0:52f:9ed4:8d76 with SMTP id
 d75a77b69052e-5603e376d01mr11307231cf.14.1797435923982; Wed, 16 Dec 2026
 07:45:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:45:23 +0000
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 14:54:31 +0000
In-Reply-To: <20261216142758.3713717-2-markyacoub@google.com>
References: <20261216142758.3713717-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 15:45:23 +0000
X-Gm-Features: Aa3M54q5cj_crVRKxmCywg-3XXfVi3XD0q0d6ZQvSljhYTJGXqgWFSMC3Rsw868
Message-ID: <CAF60PtzrYq4=+hNYpxktManG8jvP1iemnrAM9gYfJiyejU2Qgg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/3] lib/igt_kms: Skip unsupported drivers in
 igt_get_crtc_current_bpc()
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:27:56AM -0500, Mark Yacoub wrote:
> Select the debugfs filename via a const char pointer and call igt_skip()
> for unsupported drivers before opening the CRTC debugfs directory. Also
> close the directory fd before igt_require(res > 0) so a failed read does
> not leak it.

Looks good to me. Skipping before opening the CRTC debugfs dir and closing fd
before igt_require() both make sense.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
