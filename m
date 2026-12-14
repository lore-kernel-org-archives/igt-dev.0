Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD846606A331
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mYGST25v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 887FA10F3FE;
	Mon, 14 Dec 2026 09:21:46 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F06BE10F3D7
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 09:20:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kap1gKGwZNVtxV2j3tiOLFx0/dK8jCXIyPPrFgCU4RPrDChrrAWDALcM1pe6k5WNFzoLbtt1DClxmC3k6uRt/il6sQaq5Mz266BJriwjSA+OWPxsKmvQ27Kd0k+iDWB4SYqWsIsl6DajabQpz+5AkzhSl/CDD/P2sQ556mSEnhPrhlLpZfcvpHxroAl7lMCDClPodwB5KtnPSjQN+B2D6DApEsFeRc8yO84trWaHB4u+qZWO4fUfPJWIhwLpdHn7vZqbBi6wdfBgUuG/t23qNbG/8WccCGB0E/3S1+Q4707JUVBj5HOpiziGbxRsUNwgv36U1Itaw/oWx9MBEmkSUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YvNsk/REc/wRv4IPEn0+thVieuRo+hIvD1+IoCJoFck=;
 b=V5l4YR8Our5mbpFWvOhk/YJtt3PiZSEyqwNDtQa4Qj+RhQ6CXOfCLpHjSklTJGt5iVHL8rOYqx5sdDe2gcLMWmPjCc9vQZskDgPoYaBgy9FnN3XHDv9xoEV+QQdAiKT9wjDJAo2kA6Oh5W7Xr9mRKXrJ/4V/qxwse/ZiEx6TPQK/ruV+ghSWRcWaEf76j4fiztcP/F98BGVyDxarR/jEg8laLsfjgV5MJ37co8QnfTjAGYf+5R599p0nFU5vDLu6tXovEjskoCiI9OrLdUTWz48A7jwOyTzk+3ux90SFM8W3hvBr2GgM56fnF53AkRx8iMQ8yVtDOUBzWLdMOfjV5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YvNsk/REc/wRv4IPEn0+thVieuRo+hIvD1+IoCJoFck=;
 b=mYGST25vU7Wl9k9AayGPyklQFnAmU6o+gahZ+mklz1fPDZsZPouRw7sif6TRV3/v1B75VG8bv58SxoNleqDtYRBrpxNsdZA8V7ebl3MWHrDILD+lMXNNpvw02PQXTuR44fjYaLbuLzfLA9HaAZv5iyKzkBODIQ4nw/L/hovge7s=
Received: from BN0PR03CA0015.namprd03.prod.outlook.com (2603:10b6:408:e6::20)
 by DM4PR12MB6277.namprd12.prod.outlook.com (2603:10b6:8:a5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 14 Dec
 2026 09:20:32 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:408:e6:cafe::88) by BN0PR03CA0015.outlook.office365.com
 (2603:10b6:408:e6::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:20:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:20:32 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:20:31 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:20:30 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 <James.Zhu@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH i-g-t 1/7] drm-uapi: sync AMDGPU profiler and PC sampling
 definitions
Date: Mon, 14 Dec 2026 17:19:20 +0800
Message-ID: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|DM4PR12MB6277:EE_
X-MS-Office365-Filtering-Correlation-Id: 73c585e2-1df9-4836-cfd1-08df59c38093
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: I5l2rQLGujtf1qEF3vglHMZAn9EFERcHvYrtjzjpkZqzhys6YK+CWVp8j/NrHzDJsqP+DDzsvbqQhJx3v+3b1HoBmYFDZ3FW8sNBOTaWQrmW/fMKpoMmE2aA3THs/3PPuwUNmRGa3R+m3CdR7Vj28HnAM95vDhTVBuYBysnuwNf3E8S2249NB/qTxpu13e94WhPkzAj22qsvZgUoxM6pLNwY7jplNH8xGiJYjZdnGD1FWKHbGd/0Kq2uAAuXGbOzh2M9Mkf2Yeh3PQHahIlpgP95brBw9SBrZV3Xtfj4TUAD9FNw8pXgw0JuycN9b+ChNSAy7zeI0oFSVqh+TA2XCFq+5gkIdxi5jjbe2WbJdg1z57RlHhbKrPxfMCgcoiVH9tgp+F4CeSZG+OZklxJ9LgjzSD0aU3ybzkWQJkmjKSkxGGs6UoZtjFMNFyl67SWo4ipQRzqZeOfUTZCViqKedaCHphUrlfxhtuA55zlSaa8A6tFR7kWVez81L+3wB+GcZ565vYQlFCLkbDJLXG/SY8sB0Arn9h5oaT5y2MzOLdUiPebXTfEaFqviVlxdLSGcXS23YUTIbCK/fh65W3tIgvPgbR+1u+jn/uOTDR5BkinI9IbuFJkOI/mdYZRQsnGGSMPZ84SQn9/rzboJztqnqWK9J6UeQMVr04FxLCsPtb51vX+OXviOIHbfzWS58z3JnelC8qQ9q2fMFK0MOrW53w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aH+327zNTFDugtm3pwNFv1X6b7VJ/7qaKZ2KK+Jwed3RnHmBxXftQtkUJC4SwhWzNyyjmArfhz+3Wfn36jNFeLN36/X8R3i70LK5QxoMzIrpq3nVJQgs55HNd5T/kCM0vGDfhG0vm2iLU9g1iPhyyopndVqU3+Coyht2ZgA66VBF7bP8vfAdDzM1nbl3YL2acYb8wQMKy9vXJlYkLPGOC4qkPy1NALWEk4vKacEb2c0bC0FunYl4XxP+Ycp1h3t1dTXSN5lhmHcIBoasMtNCGxCljfbQkdGWRQlCXS3O/Yf0lMIzmGitN7lG/3Rx+WlPOskImnwdVbudE5qkd279xAw4ksqGVFX4W9CE66N3NAlP6ZIgi/ov9B+ArKVuBxwtEv12ClrHiOaqvqANZSLKvXYCXwrR6me8ZUdJCbL+huXt3BMLrwimCE/fJAxrylCS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:20:32.0124 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 73c585e2-1df9-4836-cfd1-08df59c38093
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6277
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Import profiler ABI v2 definitions for reservations, PMC control and PC
sampling capabilities and session operations.

Cc: James Zhu <James.Zhu@amd.com>
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 include/drm-uapi/amdgpu_drm.h | 173 ++++++++++++++++++++++++++++++++++
 1 file changed, 173 insertions(+)

diff --git a/include/drm-uapi/amdgpu_drm.h b/include/drm-uapi/amdgpu_drm.h
index ddcf4b23c..d002c0063 100644
--- a/include/drm-uapi/amdgpu_drm.h
+++ b/include/drm-uapi/amdgpu_drm.h
@@ -57,6 +57,7 @@ extern "C" {
 #define DRM_AMDGPU_USERQ		0x16
 #define DRM_AMDGPU_USERQ_SIGNAL		0x17
 #define DRM_AMDGPU_USERQ_WAIT		0x18
+#define DRM_AMDGPU_PROFILER		0x1C
 #define DRM_AMDGPU_EVENTFD		0x1D
 #define DRM_AMDGPU_WAIT_EVENT		0x1E
 
@@ -79,6 +80,7 @@ extern "C" {
 #define DRM_IOCTL_AMDGPU_USERQ		DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_USERQ, union drm_amdgpu_userq)
 #define DRM_IOCTL_AMDGPU_USERQ_SIGNAL	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_USERQ_SIGNAL, struct drm_amdgpu_userq_signal)
 #define DRM_IOCTL_AMDGPU_USERQ_WAIT	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_USERQ_WAIT, struct drm_amdgpu_userq_wait)
+#define DRM_IOCTL_AMDGPU_PROFILER	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_PROFILER, struct drm_amdgpu_profiler_args)
 #define DRM_IOCTL_AMDGPU_EVENTFD \
 	DRM_IOW(DRM_COMMAND_BASE + DRM_AMDGPU_EVENTFD, struct drm_amdgpu_eventfd)
 #define DRM_IOCTL_AMDGPU_WAIT_EVENT \
@@ -1919,6 +1921,177 @@ struct drm_amdgpu_info_uq_metadata {
 #define AMDGPU_FAMILY_GC_11_5_0			150 /* GC 11.5.0 */
 #define AMDGPU_FAMILY_GC_12_0_0			152 /* GC 12.0.0 */
 
+#define AMDGPU_PROFILER_VERSION_NUM	2
+
+enum amdgpu_profiler_ops {
+	AMDGPU_PROFILER_OP_VERSION = 1,
+	AMDGPU_PROFILER_OP_RESERVE = 2,
+	AMDGPU_PROFILER_OP_PMC = 3,
+	/* PC sampling, since version 2 */
+	AMDGPU_PROFILER_OP_PCS = 4,
+};
+
+enum amdgpu_profiler_reserve_ops {
+	/* release the device reservation, only the reservation owner do this */
+	AMDGPU_PROFILER_RELEASE = 0,
+	/* reserve the device profiler */
+	AMDGPU_PROFILER_RESERVE = 1,
+	/* Clear the device profiler reservation, in case the reservation
+	 * owner can no longer release the reservation(e.g., it crashes),
+	 * This operation does not take the reservation nor touch profiler state
+	 */
+	AMDGPU_PROFILER_CLEAR_RESERVATION = 2,
+};
+
+/*
+ * PC sampling: sample the program counter of the calling file's shaders on
+ * the partition the file is opened on.
+ *
+ * A session belongs to the file that created it and is destroyed when the
+ * file is closed. All the sessions of a method on a partition share one
+ * format: CREATE with another unit or interval fails with EEXIST and returns
+ * the format in use in *sample_info_ptr. START fails with EALREADY for a
+ * started session, with EBUSY during a GPU reset or while the device is
+ * suspended and with ENODEV if the partition has no GFX instance. DESTROY
+ * fails with EBUSY for a started session.
+ *
+ * The kernel stops all the sessions on suspend, on a GPU reset and on device
+ * removal, and reports that in the kernel log only. They stay created and
+ * can be started again. STOP fails with EALREADY for them, but should still
+ * be called, and before DESTROY: until the file has stopped such a session,
+ * started one again or is closed, its shaders are sampled whenever another
+ * file samples on the partition.
+ *
+ * Every op fails with EACCES on a file that is not opened on a render node,
+ * and with EOPNOTSUPP if the device does not support PC sampling; CREATE
+ * also if it does not support the method with the unit that is asked for.
+ * EINVAL is returned for an interval the format does not allow, for a
+ * trace_id the file did not create, and for a field that must be zero and
+ * is not.
+ */
+enum amdgpu_pcs_ops {
+	/* query the sampling methods the device supports */
+	AMDGPU_PCS_OP_QUERY_CAPABILITIES = 0,
+	/* create a sampling session, returns its trace_id */
+	AMDGPU_PCS_OP_CREATE = 1,
+	/* destroy the sampling session trace_id */
+	AMDGPU_PCS_OP_DESTROY = 2,
+	/* start taking samples for the sampling session trace_id */
+	AMDGPU_PCS_OP_START = 3,
+	/* stop taking samples for the sampling session trace_id */
+	AMDGPU_PCS_OP_STOP = 4,
+};
+
+enum amdgpu_pcs_method {
+	AMDGPU_PCS_METHOD_HOSTTRAP = 1,
+	AMDGPU_PCS_METHOD_STOCHASTIC = 2,
+};
+
+/* the unit of the sampling interval */
+enum amdgpu_pcs_type {
+	/* microseconds */
+	AMDGPU_PCS_TYPE_TIME_US = 0,
+	/* graphics core clock cycles */
+	AMDGPU_PCS_TYPE_CLOCK_CYCLES = 1,
+	/* instructions issued by the compute units */
+	AMDGPU_PCS_TYPE_INSTRUCTIONS = 2,
+};
+
+/* drm_amdgpu_pcs_sample_info.flags: the interval has to be a power of 2 */
+#define AMDGPU_PCS_FLAG_POWER_OF_2	(1ULL << 0)
+
+struct drm_amdgpu_pcs_sample_info {
+	/*
+	 * [in] for AMDGPU_PCS_OP_CREATE: the sampling interval, in the unit
+	 * given by type. [out] the interval in use where the format in use is
+	 * returned, 0 in a format the device supports.
+	 */
+	__aligned_u64 interval;
+	/* [out] smallest supported interval; ignored by AMDGPU_PCS_OP_CREATE */
+	__aligned_u64 interval_min;
+	/* [out] largest supported interval; ignored by AMDGPU_PCS_OP_CREATE */
+	__aligned_u64 interval_max;
+	/*
+	 * [out] AMDGPU_PCS_FLAG_*, restrictions on the interval; ignored by
+	 * AMDGPU_PCS_OP_CREATE
+	 */
+	__aligned_u64 flags;
+	/* [in/out] enum amdgpu_pcs_method */
+	__u32 method;
+	/* [in/out] enum amdgpu_pcs_type */
+	__u32 type;
+};
+
+/*
+ * drm_amdgpu_pcs_args.flags for AMDGPU_PCS_OP_QUERY_CAPABILITIES: return
+ * all the formats the device supports. If not set and there are sampling
+ * sessions on the partition, return only the formats they use.
+ */
+#define AMDGPU_PCS_QUERY_TYPE_FULL	(1 << 0)
+
+struct drm_amdgpu_pcs_args {
+	/*
+	 * [in] pointer to an array of struct drm_amdgpu_pcs_sample_info, which
+	 * AMDGPU_PCS_OP_QUERY_CAPABILITIES fills in. AMDGPU_PCS_OP_CREATE reads
+	 * it, with exactly one entry, and writes it when it fails with EEXIST.
+	 * The other ops ignore it and num_sample_info.
+	 */
+	__aligned_u64 sample_info_ptr;
+	/*
+	 * [in/out] number of entries in the array. On return from
+	 * AMDGPU_PCS_OP_QUERY_CAPABILITIES it is the number of formats there
+	 * are to return. With sample_info_ptr or num_sample_info zero, only
+	 * that number is returned. With an array that is too small for all
+	 * of them, the query fails with ENOSPC and returns no format.
+	 */
+	__u32 num_sample_info;
+	/* enum amdgpu_pcs_ops */
+	__u32 op;
+	/*
+	 * The sampling session: [out] for AMDGPU_PCS_OP_CREATE, never 0;
+	 * [in] for AMDGPU_PCS_OP_DESTROY, AMDGPU_PCS_OP_START and
+	 * AMDGPU_PCS_OP_STOP. Ignored by AMDGPU_PCS_OP_QUERY_CAPABILITIES.
+	 */
+	__u32 trace_id;
+	/*
+	 * [in] AMDGPU_PCS_QUERY_* for AMDGPU_PCS_OP_QUERY_CAPABILITIES, with
+	 * the unused bits zero; must be zero for the other ops
+	 */
+	__u32 flags;
+	/*
+	 * [out] version of the PC sampling interface, returned by
+	 * AMDGPU_PCS_OP_QUERY_CAPABILITIES: major version in the upper 16
+	 * bits, minor version in the lower 16 bits. Ignored on input.
+	 */
+	__u32 version;
+	/* must be zero */
+	__u32 pad;
+};
+
+struct drm_amdgpu_profiler_args {
+	/* enum amdgpu_profiler_ops */
+	__u8 op;
+	/* must be zero; pads the header to 64 bits */
+	__u8 pad[7];
+	/*
+	 * The arguments of the op, at a 64-bit aligned offset on every ABI.
+	 * The argument struct of a new profiler feature is added here and
+	 * must be 64-bit aligned, which means: no implicit padding,
+	 * __aligned_u64 for its 64-bit members, and a size that is a multiple
+	 * of 8 bytes.
+	 */
+	union {
+		/* AMDGPU_PROFILER_OP_RESERVE: enum amdgpu_profiler_reserve_ops */
+		__u8 reserve;
+		/* AMDGPU_PROFILER_OP_PMC: 1 enable PMC, 0 disable PMC */
+		__u8 perfcount_enable;
+		/* AMDGPU_PROFILER_OP_VERSION: AMDGPU_PROFILER_VERSION_NUM */
+		__u32 version;
+		/* AMDGPU_PROFILER_OP_PCS */
+		struct drm_amdgpu_pcs_args pcs;
+	};
+};
+
 #if defined(__cplusplus)
 }
 #endif
-- 
2.50.1

