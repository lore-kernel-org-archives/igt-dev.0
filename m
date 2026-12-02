Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E71606A322
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 06:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=NRqk9fz2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E86F10EA0B;
	Wed,  2 Dec 2026 06:38:16 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C67510E35F
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 06:34:23 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B24veu03237300
 for <igt-dev@lists.freedesktop.org>; Wed, 2 Dec 2026 06:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=A
 dg1/xdAZY65ZlDNJm1Vxf4OhFdSjQakidw3RXSqFQI=; b=NRqk9fz2hJrlNGJWw
 OQUivPTKmVBEjIvXMdIotGnBrZdUW1/Jj7KXlRly1UgHDmfw8BDgm85u7eOhTLdJ
 ODvXaplGQERxfhThI3EXaSHcI85swfrfzto4leVI/fQT7D5By293mnx/kT3DGg3s
 oMMjgOFXyEpAg5bp4mAt7WQY7b8uyFsOffK5soHDo7Yfh6LCZ6u8wrJt76Y1SG/m
 32aRe745t9kKMrZIM3moEyL5nKYBHY+C44IhdOLZ5E2SuZWAZ4A2ZRlUzCNhTpOi
 4hCxk0DN4yiNF3AAkkyJ6OhZM4PE4vIpC6SP0Peyz71cbb5qF6AasX6RsUa4N2HF
 RJjZQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp73-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1)
 for <igt-dev@lists.freedesktop.org>; Wed, 02 Dec 2026 06:34:22 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:34:20 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Wed, 2 Dec 2026 12:04:06 +0530
Subject: [PATCH i-g-t 2/3] tests/imagination: Add padding field validation
 for destroy context IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-padding_test-v1-2-250ffd4c6da2@imgtec.com>
References: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
In-Reply-To: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
To: Development mailing list for IGT GPU Tools <igt-dev@lists.freedesktop.org>
CC: Alessio Belle <alessio.belle@imgtec.com>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>, Luigi Santivetti <luigi.santivetti@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=990;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=zXt+J6pzLCxIJ12bd/FfMqdvHXxlAW1ivonD6IhE+Fg=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrD7voNWRUTr5PDBZjWcjT4wryrTXTK16N6Z1jM
 nZHn59onPqJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaw+76AAKCRDQJndZfgLx
 cKLkD/9EGglOTF0wPwErRebzBZ3jaaj/0fUhiaLqZkJoi1gEfNN+LX2DqBL711vp1sKz120dzv5
 6fBeQCjfiV+24j86H9UWlStOUalRrpIPeSGej6BHScxbTcAWxWEx45QxLQlfbbZTnvMqNL7VQCH
 pyy6DNynxulSSqkH+gBAa9kZ48Vfs1bUqKxJgdL5j10oZin9Tr5/DZ9bnsAopgU2jDd9Q3g5KvS
 rhyRWwNuIQ8mNzrbBzbz2v2cYy/fa+qEY4X0Pr73g1gb0Eai3y/MkwClVQk6gwGGS7XoexHkJUk
 mHNl+AA/ZDyFnFutbo1VqLEV3uJbLjyu68vOyYpb4ZEzxSNDJZspI6kTmDa0oxkIMnbBCU2MwHw
 KFzCCW8FpEsjY1adJqSDfrY5pimaD1CRjshWxOCWuOGe9Yaed3eWTpI3ChqixsAJbVHa0mLVevc
 7rnmdM5v/pyklpfL2zzksOAJQtbIPaL8q/M6d5pzFzXXhsZRQuYEC5+Fh04ndAFVYCfWihzEn7S
 ZHXIKN9VN/SAH80It9JGzEbK6yy0rATBe21OgnHlHh1d8x20aUfNLbzqasaKIxZBBDBF9dTgMOI
 K1POoUkd2Pi76+ZJQJLtlroc6eauAH4yscDbNRazf1qJYC/nqEKIVu0xz2YB8uF8Lt4nLnhvU9E
 jPB4+gG5QlA6Lcg==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-ORIG-GUID: aXe1EFatoxUETa3PohdcYmjRZ_Yu_DqM
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbbee cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=3xQII4qCw5idX_TXROMA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: aXe1EFatoxUETa3PohdcYmjRZ_Yu_DqM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX09YyXhx3shyu
 GGqYzcv+CF4r4ws+2BGJJP1Y+lkTwSjBYvOEmef5Vw7rDVSjkvvMVI7RyjKkmX3Y6cqy2rxfZbt
 cKup+uiF371iQ8yAgkjrrA7Vv3mgAEtzCic49IUhNelHoUEaMXp/ZJD/PyXARdtGHgcb9O+x/2D
 FMIEM60Ip+2cZ9D9O/1OSkccw3wOFSvJ93xDha9sNghZkCJjksBLEOHX97s8W4kRY7pwyATq8E9
 id74PCw/C+ZOyThp3v44bf1NvkBrs51VoWC4tYLA11YIvgB2E2A2ADKt9cjO9rzkFquDdbRGKg3
 vkfkWd9Ww9/tkY/VZtlPhKfiDuifqiC/ym1bOmzA1o4lZPw4/uNhlWyGH0z5O//T/f6B9PRWt4x
 un/1utOXg8dpRXSP3UiLNsnl43ZsgSiRWlH3Hsc7ohPE8RqNpCDRSjqQh9plvcse2B5E/Sr18Mj
 0T6VCdfCY9d4CxHc9Nw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX4B/2tZ62DG6a
 0Ef7O/A33fCr1ZThr9Bmf0ENJSh/GMd7nQMAE2+8SqwKkmU9kPba9UDzDsyb3vWjLzvjyCOZJ/c
 CQ3KeXqzid+2O6jYJ9zSboH/qgpVcJs=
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

Add a new subtest to validate destroy context IOCTL failure for a
non-zero padding field.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 tests/imagination/pvr_submit_jobs.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tests/imagination/pvr_submit_jobs.c b/tests/imagination/pvr_submit_jobs.c
index 21ccb03fd..ed96b60d7 100644
--- a/tests/imagination/pvr_submit_jobs.c
+++ b/tests/imagination/pvr_submit_jobs.c
@@ -640,6 +640,18 @@ int igt_main()
 		}
 	}
 
+	igt_describe("Padding field validation for destroy context IOCTL");
+	igt_subtest("submit-jobs-destroy-context-nonzero-padding-field")
+	{
+		struct drm_pvr_ioctl_destroy_context_args destroy_context_args = {
+			.handle = compute_vm_ctx_handle,
+			._padding_4 = 1,
+		};
+
+		do_ioctl_err(fd, DRM_IOCTL_PVR_DESTROY_CONTEXT,
+			     &destroy_context_args, EINVAL);
+	}
+
 	igt_fixture()
 	{
 		igt_pvr_ioctl_destroy_hwrt_dataset(fd, hwrt_handle);

-- 
2.43.0

