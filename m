Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582FE606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g/Oy5+Ad
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10E6910EAD6;
	Sat, 12 Dec 2026 00:30:48 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9D9010EFA3
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:20:47 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-537548d4bc0so37134711cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034847; x=1797639647;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RJIV2RlW8+9Cn0Enu8SMYkRLARVxVp4rtHAMpbGCBsQ=;
 b=g/Oy5+Ad3cBMSG0kO5ZgT+uWhYXgiqmM8hHIHcqaeseNBuh7LwHtRz1cjv7vQTOAQ8
 bCygW82L7gEytvX+EHxl7l85rwgFRE+Cz/+rwAHL4Zx15HxDuQpKToiFw7vP8dy0Cn+/
 PA2X606Oy76g4NpG6Litv2GiKd9NoKbaqWYLYH7MCn8+u6jjwYp9xcv9Qu9trmKExVhj
 QHuaUSPlnyNye10J/k6/evXpBWmB9VtFa7bkZAhfd634vOxfZjgbtqWcTfIDpOMiB0K3
 ibTVZTzQKOYYJkkXLC80BzJ4p5ppIdSKFbU+Hb7OBDLsl0b1ljlnd9d2JsS3gHfPTOdL
 FnRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034847; x=1797639647;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RJIV2RlW8+9Cn0Enu8SMYkRLARVxVp4rtHAMpbGCBsQ=;
 b=OyTSvAof6o/fyMuBRhhjPEf2bbC/X39rYA6HpwqDlf7D9NglzketKZFFNZ6EPeP2M0
 g5Dvr9yCbKmgOX8yACsOg29yQ4WhMxrGLPxdDE6TsWFP13/r03CAWeOKHu35T64QSZx9
 S+m71p9+SvJnYtx8heoseKPsZv1yKbyB4Oxo1LjgBNMoCPi04Oc20GGnmK3s1mPw1Ct2
 JBZ6QxE/UVTJoXiz+3yJyfXZoPkvOO2d5l2L5RK4npIlUl0bVLiCZ/Sm4lw2XpY3n36g
 XIernnIDblDTZw/VoxKTsrFPuvA2NkDrXM284KN8Tbby7XBTKKnVG+rDRqOefCk7CK8k
 kA+A==
X-Gm-Message-State: APuU4Z/+AtMDR+jWFXrP0aDinVCTe3PfV0XlWZEr/XmH7/2UP4qIAKHH
 +g5wyb5jLMrrhaQ7zGIWhYqprJCO5pI6ha6QeJvtuws5KpR6EnkpCTnpoFdZlfDbW++MCw+/3Pr
 6TH4unmmepnqWtRJ6UHkR7Q==
X-Received: from qtcrf12-n2.prod.google.com
 ([2002:a05:622a:ea0c:20b0:55b:ad90:3424])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:486:b0:55e:6091:bce4 with SMTP id
 d75a77b69052e-55e990e13bcmr83634531cf.27.1797034846460; 
 Fri, 11 Dec 2026 16:20:46 -0800 (PST)
Date: Fri, 11 Dec 2026 19:20:46 -0500
In-Reply-To: <20261212001052.1298110-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001052.1298110-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212002046.4118752-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v3 2/2] tests/kms_rotation_crc: Remove unused format
 loop in test_plane_rotation
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
Cc: igt-dev@lists.freedesktop.org, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Good catch, Gil. Sent v4 with your suggested lifetime fix:

- Kept data->fb_flip out of remove_fbs().
- Saved old_flip = data->fb_flip in prepare_fbs() (after igt_require()
  so a skip never drops the handle) and removed old_flip right after
  the first igt_display_commit2() replaces it on screen.
- Removed data->fb_flip after igt_display_reset() in cleanup_crtc().
- Dropped your Reviewed-by on Patch 2 so you can take a quick look at v4
  (kept it on Patch 1).
