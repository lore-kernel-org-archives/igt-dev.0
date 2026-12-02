Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C335606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 06:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=O1fuIS9d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1084210EAA1;
	Wed,  2 Dec 2026 06:36:25 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27E2010E446
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 06:34:22 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B24vetx3237300
 for <igt-dev@lists.freedesktop.org>; Wed, 2 Dec 2026 06:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=K
 u3QJc3dJaqIQ5rvSi989KorZO1NWWDAeOTF+Wzq4X4=; b=O1fuIS9dnu1D1hVFF
 rerxHkBzLa3CxyXqZF1kgOOKOJVq92eTla4bpiVAoaMIWf340qDhWT0u/U2cZQr6
 JxZGCErJsBbC4AguRookhi84hHzKsE2wtojFOr/o4QiGtcdBMufRElw7cTMSEerP
 xOke4GocZR+8r1KnpPYnL9JeKlvHySf21bkDPWmRsNf2cRuT7mNZPyCi7eH7z851
 Pi1OLjJLw7y4cpxCkBmHJqvxHeknz3PPZwWPgBgCxH9zotLDu5dn0Hl1dKBD9Ons
 ntSU8unRt06kQz88Ar/YwahZzqsK7JO6mq9/6J2psbS3GEeNoCxDa9v4FKAS9C+C
 5lKiw==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp72-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1)
 for <igt-dev@lists.freedesktop.org>; Wed, 02 Dec 2026 06:34:20 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:34:19 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Wed, 2 Dec 2026 12:04:05 +0530
Subject: [PATCH i-g-t 1/3] tests/imagination: Add padding field validation
 for map/unmap IOCTLs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-padding_test-v1-1-250ffd4c6da2@imgtec.com>
References: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
In-Reply-To: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
To: Development mailing list for IGT GPU Tools <igt-dev@lists.freedesktop.org>
CC: Alessio Belle <alessio.belle@imgtec.com>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>, Luigi Santivetti <luigi.santivetti@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2128;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=XRHbdylWQLyzdy6Tj7oacQXAMOT2Hedy3pKTgCWg//s=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrD7voNuPUAnw4a4G1j3LvESFqNM9ni/S8HtB3h
 KVXZc+bWOeJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaw+76AAKCRDQJndZfgLx
 cPMdEACtyw5ymbwEEhdhWSiqrOmgkD4pzNhxlldoiw5jFw7BQNgFO+fy8B1yIGIc+WHgKQRTYFh
 +6H3FQBlL7/T1Qv7d6lngE3lbSETMxifA6ag5Ro7Pbnzc1Q0ZGnxotqPQWmIX702778IBydR5W4
 U/c1DOOdZys6LU/xAWP1WG5RVD1F6EPwhQSe+3k7EUIsZVdsqH96bPSXD0sSV43YeXnAApEW1We
 8YfFC69TVJlPzfvI9GhxpJKQPF1ngUhrqw0RcBADeXgyGELIwKdXtLcJ05qaSBZ/8kMleJIoCL2
 hf1ipJG4EgXTh3pWEDvKA55I7vDIbEU5E947lYmx2f3AREJmvieJgEaG18O+ekU4ZA2MTpZ3ObB
 qW71GieoiXUWQuAfny+9HvRLD7bc4MhHupWxfsaaqFGbG+HwAYZU+vtgn0ZlfpTctvRt1ww9Oj6
 fnS48UhDpMHfRH4hw5pyWFhbSYMEMWCqN4JDn9aWLRyhpRxpNzRhd+mRzzCVnmvkdWWpOaomDFP
 hjgMhAO9EjFXdWASsKDzMAJK4OZTU4eKl47DFnzjqRPJBusJFEJFU3NMe2ZQorwJBLsGHF9+MC+
 +iNA4MA+4ppsql0hFUFsXpZagEzAkE8foDorKHST1ztQuhwLHGdOQlvpPJt1P99WHaeU/yNkeL+
 z1ejhUtT0TRT7Ug==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-ORIG-GUID: JMjhDaRjAiUagfob70-s96ZtTpuK-I13
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbbec cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=mYvKyNLRXnVQnTT9hXkA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: JMjhDaRjAiUagfob70-s96ZtTpuK-I13
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfXwVDrt6rnTEgk
 joO9D0JseMr9lb4vN/lWGIOSPurEco00zrzwWQCfMvBgN+wQdz0EOqOCVPAtegeIh2ILqddwygG
 XKjZrdecDlPjFiy4f+tu+8EYK1zMjdTppBG4pSctWT4QjvwfshlKItCkr9LxCLIWyuCsZSkDHXS
 RXdJN9UuevXX+Jl9kes+wZ3f6VeDvjtOA3oPwrqlBNEK7bSSVUb/TXFIdAnEPf4+TiMIQTUxFpo
 V4Iq8gfji5V7WYzr2jzNtPySreTP5jdtYpSWsY8NZEqApsbh8s+KzfsASUPAt+cRr8FfLRADlhw
 A/E5P6mYYhsSWmu/fLQo3vMNESkOkuLCBGGhKuewhhCBOAs78Me0ru6Guiinf1VEBB9otmbN5HP
 Rbwcfuop4L+rN6gHDWbEEDCEokg1UdUX3QCoiEY9c+E6Y7685xA4tu17bK4XhOUPybG4tdx0o+G
 N/W6Mp/rP3miNhyC2Ow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX7+DPVenL6bD4
 VqqOaossSufP7x52XcD9Pst5bcj5dXbMHHmuV210nX9qmAR6DvFbLyJ0aj67DQsgmPuRjRVWcsC
 PxiOjp+uT+3Rx8TTsOOatPAaxbAU9eg=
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

Add a new subtest to validate map and unmap IOCTLs failure for a
non-zero padding field.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 tests/imagination/pvr_vm_map.c | 47 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tests/imagination/pvr_vm_map.c b/tests/imagination/pvr_vm_map.c
index c74cc4f62..dc6d1d6f5 100644
--- a/tests/imagination/pvr_vm_map.c
+++ b/tests/imagination/pvr_vm_map.c
@@ -190,4 +190,51 @@ int igt_main()
 			remap_range(fd, addr, size, addr + size / 2, size / 4);
 		}
 	}
+
+	igt_describe("Padding field validation for map IOCTL");
+	igt_subtest("map-padding-non-zero-failure") {
+		size_t bo_size = LEAK_BO_SIZE;
+		const uint64_t addr = align_up(heap.base, SZ_2M) + SZ_1M;
+		const uint32_t handle = igt_pvr_ioctl_create_bo(fd, &bo_size);
+		const uint32_t vm_ctx = igt_pvr_ioctl_create_vm_context(fd, 0);
+
+		struct drm_pvr_ioctl_vm_map_args map_arg = {
+			.vm_context_handle = vm_ctx,
+			.flags = 0,
+			.device_addr = addr,
+			.handle = handle,
+			.offset = 0,
+			.size = bo_size,
+			._padding_14 = 1,
+		};
+
+		do_ioctl_err(fd, DRM_IOCTL_PVR_VM_MAP, &map_arg, EINVAL);
+
+		gem_close(fd, handle);
+		igt_pvr_ioctl_destroy_vm_context(fd, vm_ctx, 0);
+	}
+
+	igt_describe("Padding field validation for unmap IOCTL");
+	igt_subtest("unmap-padding-non-zero-failure") {
+		size_t bo_size = LEAK_BO_SIZE;
+		const uint64_t addr = align_up(heap.base, SZ_2M) + SZ_1M;
+		const uint32_t handle = igt_pvr_ioctl_create_bo(fd, &bo_size);
+		const uint32_t vm_ctx = igt_pvr_ioctl_create_vm_context(fd, 0);
+
+		struct drm_pvr_ioctl_vm_unmap_args unmap_arg = {
+			.vm_context_handle = vm_ctx,
+			._padding_4 = 1,
+			.device_addr = addr,
+			.size = bo_size,
+		};
+
+		igt_pvr_ioctl_vm_map(fd, vm_ctx, handle, addr, 0, bo_size);
+		do_ioctl_err(fd, DRM_IOCTL_PVR_VM_UNMAP, &unmap_arg, EINVAL);
+
+		/* Unmap the memory */
+		igt_pvr_ioctl_vm_unmap(fd, vm_ctx, addr, bo_size);
+
+		gem_close(fd, handle);
+		igt_pvr_ioctl_destroy_vm_context(fd, vm_ctx, 0);
+	}
 }

-- 
2.43.0

