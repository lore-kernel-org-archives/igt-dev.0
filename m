Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A0C606A31F
	for <igt-dev@archiver.kernel.org>; Sat,  2 Jan 2027 12:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=dnehring@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=T5KHZ4j0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A621510ED2F;
	Sat,  2 Jan 2027 12:42:05 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AD0810E506
 for <igt-dev@lists.freedesktop.org>; Sat,  2 Jan 2027 12:40:51 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798893650; mf=PGRuZWhyaW5nQGdteC5uZXQ+;
 rt=PGlndC1kZXZAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:qk6tAW2K8Ekt+liHppGdvc8StmUO
 BfE81HC6QnMDKr6DQnLfDF41n3YlHH5pGPUZmBb+1gWoXmz54sX0w1C6MUBAA1HVJ9iY0Na6wvE
 g8nEL6AYSkcZWK3KdNeIWSRswZ7aOqydBRIgoCns+umWpKCSEu/v3oWK6njBf4eFw75cGwUtauH
 zza8hodRAORBJlaXoP04MeTjQkuu87Ca783bTLBaE3bzYif7t17y8VAa4dgXnUXGYJVG1z1o4mk
 9PNvd1WDI7kQ+afar29m+ZpOGwtfhC6TJbcxP/9URDOiiA7l8iAKDaKNFkIdf0haUJNKFTo5vQ3
 Vz+M8qBsMAIAXQ==;
Message-Instance: m=1; h=sha256: k+WgknvwiFRfylFLICN5Z5+kOliBbRtzgxJ8UWs3OoU=:
 So7LXuU2hYxHnvulZcYWBqPgiHWR3RdWR84KrcOeTgo=, sha512:
 kzHhYml+ty1fiiPaeYc5XaSvgKwKQdfttbj/xjG6g25oUMrlfxsUR2u+8uKzuNy7CFgjA6qv5TJB5bVkMRULLA==:
 7/aY+b9McV20+itLrDuwLVIPwNgrQIwJhe3cdTKTcU99wXC9oV6IVnMQu3GnjukWNZVE4mnELB2i4IiKkx21qQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1798893649; x=1799498449; i=dnehring@gmx.net;
 bh=rt0TCl/MXYup/VS3ZNX2jWS+u98UpDfDgqKdyKNNG/g=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=T5KHZ4j0oIjHfzX9lbtnzwQrw4vCf5izWQG9eKLXsWY4KMTuYIwloXjY4OoW2AvK
 aUDtKKOdkKYyvfE9gDxfQZ+5ddZ11YO+EjQ6j70R7/KlmN8AHMH/wSh4Kw9AMnSob
 GkQHy6Yo/MlHWcLcNo+hMl0NotWV2a2bosFuQj1vGC8HNy7Bv4SqQMA1C9OAGuDif
 W5N1l6JevjclzpRU0avUh5Y0d/6TOXRMlaQ0FNy3Ee+x2H4m54+n/VoWTR24AoHC6
 vh61GfC4aU3BwwIP4cVy9P5LsAIXNDFuiro81LeYxLQSSN2Vb7mZiSFRFvQl9EJQQ
 i8dOv6FNGoFA5N49ng==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M4JqV-1xkFWq2sc5-009PdE; Sat, 02
 Jan 2027 13:40:49 +0100
Received: by nuc.fritz.box (Postfix, from userid 1000)
 id 3DC0312A22E; Sat, 02 Jan 2027 13:40:49 +0100 (CET)
From: Dirk Nehring <dnehring@gmx.net>
To: igt-dev@lists.freedesktop.org
Cc: Dirk Nehring <dnehring@gmx.net>
Subject: [PATCH i-g-t] tests/kms_dither: Add 10 bpc framebuffer on 8 bpc output
Date: Sat,  2 Jan 2027 13:40:47 +0100
Message-ID: <20270102124047.591923-1-dnehring@gmx.net>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:VIEnxxjMqFJUcL5WjkM87eKhIEVuqYAR4A1hZoabF83MthlRd9E
 RYc1CF8FJofJnqk1kjxZBRIPFm/QUxOIjP9mPPWxQIPoC7KgqZgIqVUgHbj9rYlPNXFByJN
 I4khHejEtRKwiWzdOt52aKxuO070w0YLCq9e1gW74dM1NxzRg+iD13A1Ip1WhLaJNWNFrqU
 CVpPF6Y8vUFo558V3mt/A==
UI-OutboundReport: notjunk:1;M01:P0:E28Xm8lLM0A=;xOwCfu4QMnRoKi8WgLHG1/hIKhR
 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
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that dithering is on when a 10 bpc framebuffer is shown on an
8 bpc output. i915 and xe need the kernel patch "drm/i915/display:
Dither from more than 8 bpc to 8 bpc" for this, the test fails without
it. Skip it on platforms before Broadwell, they dither only to 6 bpc.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dirk Nehring <dnehring@gmx.net>
=2D--
 tests/kms_dither.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tests/kms_dither.c b/tests/kms_dither.c
index 236e5c7..f9e629d 100644
=2D-- a/tests/kms_dither.c
+++ b/tests/kms_dither.c
@@ -44,6 +44,9 @@
  *
  * SUBTEST: fb-8bpc-vs-panel-8bpc
  * Description: Framebuffer BPC:8, Panel BPC:8, Expected Dither:Disable
+ *
+ * SUBTEST: fb-10bpc-vs-panel-8bpc
+ * Description: Framebuffer BPC:10, Panel BPC:8, Expected Dither:Enable
  */
=20
 IGT_TEST_DESCRIPTION("Test Dithering block status");
@@ -118,6 +121,13 @@ static void test_dithering(data_t *data, igt_crtc_t *=
crtc,
 	int bpc, ret;
 	bool constraint;
=20
+	/* Older platforms dither only to 6 bpc */
+	if (fb_bpc > 8 && output_bpc =3D=3D 8 && is_intel_device(data->drm_fd)) =
{
+		uint32_t devid =3D intel_get_drm_devid(data->drm_fd);
+
+		igt_require(IS_BROADWELL(devid) || intel_display_ver(devid) >=3D 9);
+	}
+
 	igt_info("Dithering test execution on %s PIPE_%s\n",
 			output->name, igt_crtc_name(crtc));
 	prepare_test(data, output, crtc);
@@ -259,6 +269,7 @@ int igt_main()
 	} tests[] =3D {
 		{ IGT_FRAME_BUFFER_BPC_8, DRM_FORMAT_XRGB8888, IGT_CONNECTOR_BPC_6 },
 		{ IGT_FRAME_BUFFER_BPC_8, DRM_FORMAT_XRGB8888, IGT_CONNECTOR_BPC_8 },
+		{ IGT_FRAME_BUFFER_BPC_10, DRM_FORMAT_XRGB2101010, IGT_CONNECTOR_BPC_8 =
},
 	};
 	int i;
 	data_t data =3D { 0 };

base-commit: 00b410411830dd972bdb9ad675ffbf1322d7e885
=2D-=20
2.98.0

