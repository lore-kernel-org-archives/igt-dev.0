Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D986606A323
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 06:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=u7fgJOJR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3041110E446;
	Wed,  2 Dec 2026 06:35:28 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B32110EA0B
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 06:34:21 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B25RBHA3291345
 for <igt-dev@lists.freedesktop.org>; Wed, 2 Dec 2026 06:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=3yZjGxN0EjsaC6RvJHJtenR
 5hFfesOlXzeCW3FVs4FE=; b=u7fgJOJRftPo/qXLEMBoSFhrbTO7qXjF3OUkjIf
 3+H/3DZR2zvnnOlXNfJlW2H4mvrpDOffOGU0IxADNSb9FWmcqV3qI4XtbTfs74jC
 x1mKC1EnPj8XDQNXzyiWhkrgqqIRKByzUkZbyRNdm0T2xn5dama4+QfVz46SPagO
 BwRxs8m67DDjWM8h8we2Pqg0gFo9GdKe8k+xTgkuRyaTG2LsrvXIM5uOyQzpETPb
 BBBLLaVGJelwoZtn2PaIqS/Vw2PFIBkzvYuWE1LcjOU1Mo2IvyRlhr5jKnp4L7Sh
 voMQyt1VZQVt298xbO2VVooddEEkZwhFbEUldhs3pOQ2Y4g==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp71-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1)
 for <igt-dev@lists.freedesktop.org>; Wed, 02 Dec 2026 06:34:19 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:34:17 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Subject: [PATCH i-g-t 0/3] tests/imagination: Add padding field validation
 test for IOCTLs
Date: Wed, 2 Dec 2026 12:04:04 +0530
Message-ID: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN27D2sC/yXMQQqAIBCF4avErBO0sEVXiQjTqaaFhWMRSHfPa
 vPgW7w/AWMgZGiLBAFPYtp8hioLsIvxMwpy2VDJqlF5xG6cIz8PETkKXWtTayWdHC3kyx5wouv
 Ldf1vPsYVbXwbcN8PlHWUgXAAAAA=
X-Change-ID: 20261202-padding_test-535a3510d0bc
To: Development mailing list for IGT GPU Tools <igt-dev@lists.freedesktop.org>
CC: Alessio Belle <alessio.belle@imgtec.com>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>, Luigi Santivetti <luigi.santivetti@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=863;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=p0VHosfkrDj+wa/Gzgb8vhrQfmkSiN6FDckQh8QC900=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrD7vns5An0Pn3JNuk584w7/INepD114IQZqgqY
 sYY+RL0pRWJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaw+75wAKCRDQJndZfgLx
 cEpHD/9jI7ZqL6fF67meCeoeCAXCdNtmasNlFrex/CKAT/lQy8l1IJvO+EJqm+rJetsHMgXFL9U
 zl7/F7On7uD8XAk728uHO0wbT+9XoAiPV7iYB/vzViPFbvxLiYZkQj6ZT0Or/be+MJDAmHPnX33
 tOVgu1U71orwsTt4o/NwBN/TEG8G/c5BgXXw3DSQ5tzJTj6oiE4qi+erKmzhSaQq95YjG8Z7CoB
 6wMLsZeg2PION/lnuYZMZ1EaBifmwfpMesRxumKT/07wKWrf5rxmvlETmu+miZsHO/3LkpuxYQv
 mg8MGdPMhkapgbmJ7eEjHfq+ilFvf8zIbQmGO2W2lrLEJun6VmLYU/bR3a6nIXt6zoLOMD7xK1M
 kxJFqtPSoyAFAzrkt09tQCvI17iAOQ9hDf2MFZi1+HGFFavxa5rJSDRvFBhVdo9u8IgnlAtMypC
 W1vDqhXW066jjDeGX2gGos/tUKygEIt5wl+Fwmlj/rsd+Z+ftIq0HV0KOeHuuEGQVUlmeaTNsql
 SUj+dz6o5cdgONun7iMsknmx4rQ0js0QwZ7a3IPUXg5TQmX4LinegotzqjthLZKjzweA/nnfmzK
 fecQohUFS6/dQg1Rmly90LBiVbEFYncV4WA9AlWVAuujVbXtSdLWuX7TkCsEbbzZOeWfQuR6BQF
 SAoVteAUpbQRUfw==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-ORIG-GUID: r1z1Vh92W1AD2Nvtnuf9F3_2HrOcPaY4
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbbeb cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=WO9614h-XRAr9F1rkGsA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: r1z1Vh92W1AD2Nvtnuf9F3_2HrOcPaY4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfXzPMQmmBYaKaT
 Bwgf9+br9nirbHsc6dXSl52/pAnsOiCIl/AFMaLTDlwXKw5MVIepbuaNBDkGStizx0hbqBPnuQe
 GHNSsEr/dtPrJhD6bPIaqCX9OOF0eDw14rDNQLAg0b8kgrXoyDOXLgggH5JzcFzt8qdWc3ywtyy
 sn5KDsqQGxERL2Fz0pj4NbsghZ1zRnSZfpDstZAMeFbJ9w2TAgz6F5KN+wg/8CXmotkYWz3kadb
 L/C4Xlz/FWEZUoFyHzgpTO3QcfnP9ATsJrPDJDZfNyKdLKR/ZWfRQGLgchTNcfs4Flgmwo+cTiP
 miGUWHkluaVYdLwBFW4O95gNqH3fN3IW9pWVhddWpN+R+XjwHDmHx22q3BnO9Ka3MhLR/ZXJFHQ
 xkpCJ8i8srI0lLSKOKN3GU1u3BVbU1Cq3YJf0X5rMYUUVGDGTNUjtdmkU9aTmEVPX8DEWBXep87
 E9Qhi055tIfeic5gOQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfXz1HE1B00S0v0
 IGlWmv4CRdKNjfc9zRVh3oYjjQ8QkzG3r7OCtgNEvLW4Eq6upUc/JGDzFMyNNGGiX0gWG6QFZJs
 +NB1FfhTDYW/U281/EGxcIDg3Okj/G8=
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

This patch series adds missing non-zero padding field validation for
following IOCTLs:
- FW and GPU info query
- Context destroy
- Map/Unmap

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
Brajesh Gupta (3):
      tests/imagination: Add padding field validation for map/unmap IOCTLs
      tests/imagination: Add padding field validation for destroy context IOCTL
      tests/imagination: Validate padding fields in FW/GPU info IOCTLs

 tests/imagination/pvr_dev_query.c   | 19 +++++++++++++++
 tests/imagination/pvr_submit_jobs.c | 12 ++++++++++
 tests/imagination/pvr_vm_map.c      | 47 +++++++++++++++++++++++++++++++++++++
 3 files changed, 78 insertions(+)
---
base-commit: 91236650591c0a835f3c12e0bd0db402a72682e8
change-id: 20261202-padding_test-535a3510d0bc

Best regards,
--  
Brajesh Gupta <brajesh.gupta@imgtec.com>

