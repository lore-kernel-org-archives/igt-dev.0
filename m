Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B322B606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 06:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=MD+vBDcP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66A3910EA0B;
	Wed,  2 Dec 2026 06:37:21 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBFC910EA69
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 06:34:24 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B25RBHB3291345
 for <igt-dev@lists.freedesktop.org>; Wed, 2 Dec 2026 06:34:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=U
 cpjkjaS4/516PoN5Z2pyC5jtg/B1Mmv/7idu4dLsPE=; b=MD+vBDcPAn9nfPYW3
 rG1lUjYkhV3K7eHk5g3uMGP6Qjnc3gDvYFVhC+NPCH/NVcHCO4iO/2Q9QQoj1jbf
 PgoKCoNByGy+Bf59/Pi82V2aCDqc4mGUZRCUduNNaWq7k6XaX+xwx+H0d1Ygkqno
 pQjYmw1E/TMNde7S7f0jVOostKKCFatldWHUJ+AqS1jZRqq3F5+OnUOxvTCBmA2m
 OlCtlNUrwY9mCfxT42YfGajtsdjfK+wjeQDPJZOWbSWNNHE74zVgiToulDBBLcMU
 9OP3eqeKWSmmPoabuCBhSIr2ozTWxFkrI3MJp5D88yC69BcgesdJb3SEIcfhtATS
 aooOA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp74-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1)
 for <igt-dev@lists.freedesktop.org>; Wed, 02 Dec 2026 06:34:23 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:34:21 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Wed, 2 Dec 2026 12:04:07 +0530
Subject: [PATCH i-g-t 3/3] tests/imagination: Validate padding fields in
 FW/GPU info IOCTLs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-padding_test-v1-3-250ffd4c6da2@imgtec.com>
References: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
In-Reply-To: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
To: Development mailing list for IGT GPU Tools <igt-dev@lists.freedesktop.org>
CC: Alessio Belle <alessio.belle@imgtec.com>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>, Luigi Santivetti <luigi.santivetti@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1338;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=N9W4AQrtiJjfmYwpuScqagUiViS/HAVfXo3/yAt1/I8=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrD7vpxkb/fAu1zuqyUyKvki1bpwGTcxPtPIZwV
 VJt2/dCsReJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaw+76QAKCRDQJndZfgLx
 cDA+D/wOBsFIFDKYxtAOq/4ukWhAE3TaUaeXkQiJIJuHCE8ajPgpO+VZ17CBYJW67z4rlINpKVK
 /Kpyl9Lucj/o1UGWUkjXXPh/Imc45WSaI66xIkDNAnMyyQzwj+7hYykSTaqzP4FkSuh8JdBqHm/
 TG8wM/lUptJ37gBonFKyEh85jGAWUqaMQd4zEnRmhtQ2eraxUNAeFdCOJDaa9YKRNdXn78CXprd
 h810tAvedY9+HDX94DE008m3N57gq/PdVG0oLC6xN3BAW/YGUkNfuy5BM4dv8EnUuKSuOyvlf7K
 UX8yPSXcm84XOhL9JP6Io9cYw9UK+kAuH0YKxElXx2IAt9CzW8ZJ8Wz9k+JYk8kFbfi62WlNzJj
 T/TTAIjHqSnZu/Unsd1yBA4wRMA6xZLlC1NIioMs33UPXmpITDnHD6tH3KUVAo+2waX9mbAMoJ3
 e7vwFifLzjEXJBkYDbTBLRkKJzJeQYOF+sMOIqUcuCTqe69Q164ABSahEODeUvg040lhKtVCe2L
 VSCsQSx7Q+77J2Gtj0s8ZlUbxa0ZvrpG1qMgdelC5lkseHomRcu4aRclAyiQeykJ1wI5sUDdFLH
 y4cjcp0uylNu6UvhfWCRLDEbcRf28UqK43Xfb9MrK7XoBtuu819UeJHMjsEkhaIwX10J1qM2iQ+
 1cLf8YibgBe+KKg==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-ORIG-GUID: Q07q3Ep1Kpz3Fwj7-GusdE-NrmgbF6jS
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbbef cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=CA1cT-DKrOHCByijfF0A:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: Q07q3Ep1Kpz3Fwj7-GusdE-NrmgbF6jS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX0yMXbL27MZQ6
 z5fUinkeC86+k0uaB6hZAO/StqTEXZiB3adx8aZPYKye4FekR5utbh7FNlGmcwTIUoGo2XoQB+z
 3h5xYOGRbujg106zTXPPZC6wJbgQmfI2EqmI7ZTST0/oMbAzEucgH8ysKfcyqm89p/tz/qyk7uu
 qrRiSC28q2hvh4RYI/4McEBwbVu/5jSCNOEQxjycBnX6oEITUXMmi/1oCttVnUmjeHn9KjiSzMY
 NPqCq5mai5QJja5Kg8QWBq3Lvq4F5Jo1bKhuQ7am3e03BVIlQQ+DqYxLRs6ZF26ni+F2z1X9B/n
 ygtB5AGZCWl16r/dTVjvL6TgnHV3aMHGRHwB2XKRGZY3UrKHyB30vpbxEQmgdbfRa3WMp7i/nBT
 0eO0nAfL9DXb0xJm7WnnUtqIW8xeogmYgU2q3XkAX+6WrQluWhJVLLsDtmNIqu+uzlHMWc+6mNN
 NKOgURxAO4CQZBZZ0tg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX72uvb5C8ORdT
 1v7fAeo0SAOkOlmd65dCML0ElehUz1CpvYdaNmAC6w2MxUEPMXQ640Fd4qeb0WT5CGAj4+KPcXj
 AExFZKJ9Xi+Tw9xldXpI7h2FOK9X2u4=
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add validation of the FW and GPU info subtest under dev_query IOCTL for
a non-zero padding field.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 tests/imagination/pvr_dev_query.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/tests/imagination/pvr_dev_query.c b/tests/imagination/pvr_dev_query.c
index 8995ea777..17304ace8 100644
--- a/tests/imagination/pvr_dev_query.c
+++ b/tests/imagination/pvr_dev_query.c
@@ -114,6 +114,25 @@ int igt_main()
 		}
 	}
 
+	igt_describe("Test GPU info padding check for dev query");
+	igt_subtest("dev-query-gpu-info-type-nonzero-padding") {
+		struct drm_pvr_dev_query_gpu_info gpu_info_pad = {._padding_c = 1};
+
+		igt_pvr_ioctl_dev_query(fd, DRM_PVR_DEV_QUERY_GPU_INFO_GET,
+					sizeof(gpu_info_pad), &gpu_info_pad, EINVAL);
+	}
+
+	igt_describe("Test FW info padding check for dev query");
+	igt_subtest("dev-query-fw-info-type-nonzero-padding") {
+		struct drm_pvr_dev_query_fw_info fw_info_pad = {._padding_4 = 1};
+
+		if (version_major == 1 && version_minor < 1)
+			igt_skip("Skipping FW_INFO_GET padding test due to no support\n");
+
+		igt_pvr_ioctl_dev_query(fd, DRM_PVR_DEV_QUERY_FW_INFO_GET,
+					sizeof(fw_info_pad), &fw_info_pad, EINVAL);
+	}
+
 	igt_fixture()
 	{
 		drm_close_driver(fd);

-- 
2.43.0

