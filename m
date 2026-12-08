Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD1E606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgXQYpot
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E21E410E06B;
	Tue,  8 Dec 2026 13:51:59 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAC8510E690
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:50:53 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so3598155b3a.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 05:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796737853; x=1797342653; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4a06Wlqkp+KMuCmlQp0X3pEc/TwRE588wUFtiViLe7o=;
 b=JgXQYpotnrvIdZxt05j0+ePuiubKFAzdi3Fn5Q/hXd3QrODlJ3Xn7vN/36q8elVhNm
 DofSPwLHpUNU8AH7UkoVURRZ8qbGs+Q29QxJLb0nz98DkDEsBbPgttaRl7ltXGgpgtbk
 8MPmgy/EMWJyju2Knljn9jxzVHaquSxLmPG10dBxnR3cCr+EH+Hrv7uomi6FLlqbM13Z
 1WAlO1N/Fe0WMJ8e9DE4vs6LOiqxnDVPxfAk2QXyi5qS8WMnLdVx0m2TdOOwqcSpB4AY
 Y3L0YGlDQ8tNjggQZjtxrWsdQREQlbAoYpRg22TE8/ptTUAWSi5MvN6yLnvZGejsjv9r
 3+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796737853; x=1797342653;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4a06Wlqkp+KMuCmlQp0X3pEc/TwRE588wUFtiViLe7o=;
 b=vxWhUK6jcP5x1Xlf0uTsOm0ijRAQDX4nt6f+iPxDakgtNvrY9CWvAoXn8s4bMHyBHQ
 Y2Yp+yXBxQkvqkxOwyVuyYAM46pu4bDMlIAPbO7Vm0hVj32QcGV23KdCyXt2gC4AHD4N
 aXV51/+YKWBOT2tPVapAvNLCro4uFbY3UteIY6Oh0gaQeC7pgBUiWzoHjCWCqHGsAlZ2
 LE3xcs+PnRSUNJdtW2wpsOywJ/VaOKRI50mV3701gevDhlUvclII91EreNySJUFKV4sv
 8ZnLhzyVMQet30NAMvC/wASKlTDsZzOK6N1ahiLtgfZcINPf7fIhUj3ckNdX4ZucDHlT
 rHgQ==
X-Gm-Message-State: APuU4Z+3i/yPBnkPf6MC2BRR2mLdARdveXF9/WPuddg4C3Ik/m/xucED
 mMhuftG0EsDKntmc1utyzNYv0XfKhksOAP/7fMQ0sqA5Kb8Y3HeeOwqT42CHSg==
X-Gm-Gg: AZFdTZeZhVp9PHMMq0k7ghOneYXsRzMmF1v7e+iiLCZQ6EvvA/Ie8KqH2xc9jNpoTGx
 dFHB8BmCgyWR3uGRK3dbnAKFKgXeHMavFf1qTTcochPVmin1Ro2SaVXq4//Ncz/QGvP+vYLngYM
 sVsLfAVu6kAstJVqsgoylXmM5jvTvitBzU2kF5Oz98rvriVjHYOLRlExA2b9HN8RTV7xeuBVKDe
 KQaHm/Fh8EsapTCNDNXHvrmOCHC5OxCBZMpoa6AHwA+geq9w89ib9cMXjeP1JHCQbNeSdNDRlE/
 /9ySiW29Mq8cS92+bBZ3wI2u6x1pSnLwp5Ifsx/fqjEGy6tsmehoaNJ+GcDZdIMkaPI3f2oeJPH
 PdpBm/7zLTL19ChTPiQ7Hs8WNQvotAcMKRfm9o+kaPYAz9N6n05QUIJlgrT32C3gfeT8tfeSZ2Z
 VEthmfirfCiQojxwyS0J08lNIlicO34a3YRIXagWxwQL4UduGwBjFZARrPEokOwAcCEyF7Ip1fT
 +m3ioQ7koiquU3Jf/CTGo06Ft5YIw8S6hmp5S3vqGBnkaE+/rnPkMoFrlCvRrodlX/yBzF6inW5
 Ctb6PIIEKtO71R0j35oOP7AU81wo6Vefk3p8+G7GVePiMpi4BNiE0q0uFdvaW7MHASPkrQCksiu
 f+yhmJu7xvg==
X-Received: by 2002:a05:6a00:bd91:b0:89a:8a44:5db5 with SMTP id
 d2e1a72fcca58-8de2def3daemr12553798b3a.44.1796737852739; 
 Tue, 08 Dec 2026 05:50:52 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-210-200.dynamic-ip.hinet.net.
 [36.226.210.200]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de127cae46sm7793037b3a.24.2026.12.08.05.50.51
 for <igt-dev@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 05:50:52 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: igt-dev@lists.freedesktop.org
Subject: [PATCH i-g-t] tests/kms_vblank: Pick the first and last pipes among
 those with an output
Date: Tue,  8 Dec 2026 21:50:49 +0800
Message-ID: <20261208135049.1487868-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

Without -e, most subtests only run on the first and the last entry of
active_crtcs. The fixture fills it with every CRTC, whether or not it
can drive a connected output, so on hardware where the only output sits
on a middle pipe, those subtests run nowhere and are skipped.

On a Raspberry Pi 5 (vc4), HDMI-A-1 is connected and only works with
pipe C, which is neither the first nor the last CRTC:

  Starting subtest: accuracy-idle
  Skipping pipe C
  No dynamic tests executed.
  Subtest accuracy-idle: SKIP

Only add the CRTCs that have a valid connected output, as the comment
("Get active pipes") intends. Where every pipe can drive an output,
the list doesn't change.

Tested on a Raspberry Pi 5 (Raspberry Pi OS kernel 6.18.39) with only
HDMI-A-1 connected: 1 subtest passed and 26 were skipped before, 13
pass and 14 are skipped after (the hang, rpm and suspend ones). None
fail.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
 tests/kms_vblank.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/tests/kms_vblank.c b/tests/kms_vblank.c
index 018bc6f..d19c923 100644
--- a/tests/kms_vblank.c
+++ b/tests/kms_vblank.c
@@ -652,10 +652,16 @@ int igt_main_args("e", NULL, help_str, opt_handler, NULL)
 		igt_display_require(&data.display, fd);
 		igt_display_require_output(&data.display);
 
-		/* Get active pipes. */
+		/* Get the pipes that can drive a connected output. */
 		for_each_crtc(&data.display, crtc) {
+			igt_output_t *output;
+
 			data.crtc = crtc;
-			active_crtcs[last_crtc_index++] = crtc->crtc_index;
+
+			for_each_valid_output_on_crtc(&data.display, crtc, output) {
+				active_crtcs[last_crtc_index++] = crtc->crtc_index;
+				break;
+			}
 		}
 		last_crtc_index--;
 	}
-- 
2.51.1.windows.1

