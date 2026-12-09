Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECA9606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 22:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f1W3GAY4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 228E4112741;
	Wed,  9 Dec 2026 22:40:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98F01112724
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 22:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796855982; x=1828391982;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=unUVTDJzL8aWioIeLaKqhdkr73f/hMOa9dtaj51n2kc=;
 b=f1W3GAY4U4qRxbf3uA2aUoJo6nju8SJdu8trky/mhye1ggl3vsy8PN5+
 DDS6c5aZcVGFV1MrrYotMOGKyJuttpKeHJBJMx8nNAnNrxjmbrJQmfLR+
 DbBlwcprMxe8BjA4X0+T8BzPt939jF1n4E/IplVsQPR9lj+5cfofJcDuo
 eszVYHovxmQmDtivjMZ9TE+hE/gRJpCOdTIPrbdGZckeeKRRxfDV0AW9y
 eOabY9usSOxD58pJgN20gTWDpytfgx/W5uLO7t+6uhevdkt2M5Bq7ps5Z
 2MoGASnFdMVEqOisO+mBjX+Fx1l+Er4pTaV5vd4LVrZlQbZQXdGqU1a9+ g==;
X-CSE-ConnectionGUID: nN5ZC+G3Tju+Ou1XlpLs6A==
X-CSE-MsgGUID: 1+cPewM7S1azzSh/XbB/Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5868996"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5868996"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:39:42 -0800
X-CSE-ConnectionGUID: sqSvtInpRL66JjXs3+s3gg==
X-CSE-MsgGUID: u5Idd/uKSCe6mCtREPIHZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15310593"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:39:42 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:39:41 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:39:41 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.2) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:39:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SapJpeb2DkGzW3J/RZ5AgVOd0efozphSqQNF7YEGfhhWdl+tCcW9F8QewbKCwDpf170hHTSKANNR3YIiwry8TaUHzzNBYgS36rvwsGxeSPUm1WllFahEIQIY01Dr5z10tYS8cdTpkJDYzLYuK8iZmp/cGQ0fha5emzGIlTqpx3SRMVYh5460awABMpTtsMvavT+4tVAUiwYXAjujF3CvmYeKThULoX2BvOsDS+77+06+Hunf627b7gdgKn40T1kXngfXe3ROWYU1DAcwRNh880VLn3CGS3B6QNy0jSiH36OoqKbiZgG0DPLVvHwOT/0TgJHfUjK8fl5NIhSNojsDOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=unUVTDJzL8aWioIeLaKqhdkr73f/hMOa9dtaj51n2kc=;
 b=nPqAjDxeAEhigGH9uNgLvygc894vKOVm06R35PEds4G5s0eNckr9/lzNW+z8L2KIl8xZTIeWOEZaglBZ2LdztpOSPxeL3D7ZVN/SKWKFNoOZ15/HueiZuxsiu2NVu+P6dZR/0tDU+PpdFGjlFL/bLRpCM0C0w0Ihugvm88NKEr4x1E4HRD7DrApbNCDXUJ26LdCYWdayL5H/R1zSQEa6qGiIqe3IACZKa9lPnmn3qWiD9gcgIPWTc8G4AsfpSi+SD7U/I2ug8JoEyQARjDtldrNHh8/AAh+0j+xOl+059IuDi6w6ix2nmYlUH6uhqlPRnVXp4ZxdtYlOEbt96kc9JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM6PR11MB4595.namprd11.prod.outlook.com (2603:10b6:5:2ac::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 22:39:34 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:39:33 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t 1/2] drm-uapi/xe: Sync with workarounds query
Date: Wed,  9 Dec 2026 17:39:18 -0500
Message-ID: <247b9ada81f61e463ea1f11c68057b24de7e0a3f.1796855763.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796855763.git.rodrigo.vivi@intel.com>
References: <cover.1796855763.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR13CA0005.namprd13.prod.outlook.com
 (2603:10b6:a03:180::48) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM6PR11MB4595:EE_
X-MS-Office365-Filtering-Correlation-Id: c5ddab81-0f94-4092-99e7-08df56454bd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|22082099003|18002099003|10067099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: hnY3hJBt5cBDQ+rzHUSwZAJzvae5ymOPE3EOZnqcj0f0v0Rk7oAFqu46LoBlVwcdH52ueIJBlLCKNuTo1ObKTOYLfLkZgYaZKTPzc+fOpJP2aKkDeBOmeIq1fX8B36/a6doQoLkvoLsDaErmS+DA/4D9Vlmva7rI+nWy6LMS+ci4U58rgzRu/XXeUpe0nnITzbwBBYK+ukANqbn7cbBqfQf6aH13eRKfKAfjxT5rCzINBVGi8iyKtLuGBXkm/lkVuTL11UjH7nKt5DpIFq/Hre+HuhwQYYHr7h61F9V9TOORcMQToDVMiVb20NKZ9wLCysY4c1hVtbzGtjsowF11RSyy1sFZ5lpGIXNRhNCw6JIP4aCKA57O0RMjZylq5LCP1TWaP0syo78sBaD0zSVH1b6CzzwqU4ac6ZEUWgh/hdibbB6eMnmUZiV/YcDnjg/ib2WPKTZB05NjhmqiMhK6GrfTXmi36tQmX7Q6kbjo20cr8ohvk6toS5plObAap+KmJFwViuzZgKT8Qhd64DNpLqMZSl6PiF8DFP7i+73yYW0LFBs5Hd6zQ68mb635H1gLqJdH39NplPwa7/gzOvxDwXY3KTzoD3jZdhF6dWNHnyH4Z1dN7vG8JvtITa/l9H75QSDSD9On+nte7xjmoXA/3KGDzNi0I/zpevSPXdDoavg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?i+Vv3xask3RJ83yrJV+OZVfwcxvHltTsK44n+F77o9dwvRvMDHR+1fzUhkL8?=
 =?us-ascii?Q?TSeleQL2Wnp2C44yCuUMBdDHjeCPIPUlngYO4MkiacHU+/I7ukHg2sEgYila?=
 =?us-ascii?Q?RhuiMEiYoiRyBEzGaviSgq8f0EncRr3+Vu77YnTv0ER50dBvWtjraZwCz2aQ?=
 =?us-ascii?Q?1Wk9HYxS0sLTsuejLodO6K/p9XDJVT4PBhI9GQpElVyisYWF/kYldf3p1FVA?=
 =?us-ascii?Q?sp8Tmp+n6xkGzKmC9oJF5s0eanCcbIzuY9wzppqKDK2n9bZN99yS1CtEP+xd?=
 =?us-ascii?Q?2z+Ao0ZTEwVGRnFKIyzcEl/pQvx4vkmP0YLPykftvPhgE9nae+4CSzpHCDE9?=
 =?us-ascii?Q?XQjx+WIFnCgZJjA+FvXY4VTLZV21b7EA+WPDgsKBf0aIow/CszBlccFK1yTd?=
 =?us-ascii?Q?eF/LL1qAnsoojSubqgByS14NVYGQL2kxEU2euGP7+OkXG3IDXTzWR71YVi1Y?=
 =?us-ascii?Q?WVlO3qgc0A3K9GTdtRiyrc9rhH3Ushqhv9M3vyMSwvyOERc/i+O/l5/GQ7Je?=
 =?us-ascii?Q?mpHlaZhQNSvwcUleAeNGtcdSziAT+/BKrPa/SNEkpl5RS/jGUz/fnAvH5a0v?=
 =?us-ascii?Q?rri6HFxiWRmVgdSHIlewE6PNGoELIUj+edbDiRkjnkz05Zfex468zhuClF4K?=
 =?us-ascii?Q?j9Uftey9AcRyWhO88VOaXnKmYyf2PaRar3AtOCv8DUTcP7bBLtGTkDzmJxg9?=
 =?us-ascii?Q?bfJPJjuQyUFScRTXMbv18lPBa9H3GgnhNKEraXPYJutwJ1xPuV9uMh82Gxfh?=
 =?us-ascii?Q?Gtm1tIyZEojyyHlBQ98oyYi/LrIuuOgS+lXbZ7TPEPS6vDOgXUmGEn8NMO1B?=
 =?us-ascii?Q?KS3q5UkPcOKH15qCNnsrzopvYmTc0FShCix62ol1ikNWZrX9i477kXN8sZRn?=
 =?us-ascii?Q?rc/BypJl9goKpwgED4HOw3HdEUPksN3Wm5eeBHwlzbDXv/Z2sqQ1wBXvuylI?=
 =?us-ascii?Q?PcZHIIbW4Qph4aZQrmDgiTT5hoXquWPHNbEqPNnc5DOvvkqqOBSpgs49F4/p?=
 =?us-ascii?Q?3fY1EnDiJWVTlZIkIzhofo30ITF24w83swE8O99dJIkOXFrlZXDAA8B6CmNC?=
 =?us-ascii?Q?XJUBJUm0eNW+cagQ8sgazlBZLjRM2bIKY6F1cnG4DJHsfehFPtq3idgANaJ0?=
 =?us-ascii?Q?0f/6W8N6xgo4zoza087c9dBfEvMcEq806bmFxZpIPt6VGkB4eHuSzo6hbIg3?=
 =?us-ascii?Q?3dnNQ4uo0E2OKJg7ndHTOncWGVghx71d7hRCZe2FvlgfyTmv+paIEIfE/OPP?=
 =?us-ascii?Q?SyhZSfuZ3zeuMp5p8l9KEnWGRYCDi3NG3NeNMc5sQTNBlYr/D/46ys9SQkK3?=
 =?us-ascii?Q?oc9Ry5FZ1hJG3jtFjBeNYHmTykQWyFUfDp3caRFE9+5x60eVNXApjEas0BP2?=
 =?us-ascii?Q?2iDAphO89t+HgRZgWTyq9d6huCBSah9tSpvMPoaScfD0nxGd1lguhaofucby?=
 =?us-ascii?Q?PAE3arAl4cZ14kQfoQtz2gUojLvHyrN1WL7I2l/apyCgb0pXiTCUZXnAE8i9?=
 =?us-ascii?Q?IcQCbBrdKD8TsUIkuf9NybWp58GZBoPad07rNYIHtQ5F/WB1Sy+t0NZIfvvY?=
 =?us-ascii?Q?sPU+luTv8Mr1PRUcDvitXXMbsIRZbebMzjdzP+oUfTnaW9SXL6gFWS7oCQwP?=
 =?us-ascii?Q?f+NW7XX0LfmOqUl4z3hqIXrqp3kGwuxg3dJm4IO7XfcE624Aj8YDQqZeJSGc?=
 =?us-ascii?Q?EGI2xxdm6S4giFqlyOISppzqTWcPNNtFSLIEaW4/u85BQd3Rp1y8HwfB5S/3?=
 =?us-ascii?Q?tD05R8dLeg=3D=3D?=
X-Exchange-RoutingPolicyChecked: a73E7DYJ72LVQWm5VjdLKphhV8QT5myd418NgThg+XkI6ijORjG7zMq3BMv/wNnJ6QYu6PWBTKQHhN2u3CWEwwY+gCrnILLg0CG9zYclCapJbebG+CH+opadi8sQhJif68gUXMlC81gHU3C/e4DWwSOi+Wl+LZ8jXZtbpOKvv8BYE3phtQp7No1SDj+AgJJd+R9I8TY22JMb5oXpRE/M7Pw4o68iJkOlT8JwzOxkFxpbXB5yTBAPymgLpUSlgsgQ9JvY+4+qIBfR072juvPk4CG2cSrOnXYRyZZ/hixneBwUz/jRMK+X/h4WrfD07bATKGarOs1GRGqNFKqLVDT6VA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c5ddab81-0f94-4092-99e7-08df56454bd6
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:39:33.6641 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: beZiQqLxuCEPRWMroX/SMQio7sY7r+yA4w8FVfge9fTHnFISMzBfhJPAkkpG7zMfb1jC4gzC8DKutSyHKJhPug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4595
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pull in DRM_XE_DEVICE_QUERY_WORKAROUNDS so the query can be tested.
Kernel series not merged yet.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 include/drm-uapi/xe_drm.h | 45 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/include/drm-uapi/xe_drm.h b/include/drm-uapi/xe_drm.h
index e8181da88..3d8ecfd70 100644
--- a/include/drm-uapi/xe_drm.h
+++ b/include/drm-uapi/xe_drm.h
@@ -710,6 +710,7 @@ struct drm_xe_query_pxp_status {
  *  - %DRM_XE_DEVICE_QUERY_OA_UNITS
  *  - %DRM_XE_DEVICE_QUERY_PXP_STATUS
  *  - %DRM_XE_DEVICE_QUERY_EU_STALL
+ *  - %DRM_XE_DEVICE_QUERY_WORKAROUNDS
  *
  * If size is set to 0, the driver fills it with the required size for
  * the requested type of data to query. If size is equal to the required
@@ -764,6 +765,7 @@ struct drm_xe_device_query {
 #define DRM_XE_DEVICE_QUERY_OA_UNITS		8
 #define DRM_XE_DEVICE_QUERY_PXP_STATUS		9
 #define DRM_XE_DEVICE_QUERY_EU_STALL		10
+#define DRM_XE_DEVICE_QUERY_WORKAROUNDS		11
 	/** @query: The type of data to query */
 	__u32 query;
 
@@ -2182,6 +2184,49 @@ struct drm_xe_query_eu_stall {
 	__u64 sampling_rates[];
 };
 
+/**
+ * struct drm_xe_workaround - A workaround applied on the device
+ */
+struct drm_xe_workaround {
+	/** @id: hardware workaround number */
+	__u64 id;
+
+	/**
+	 * @flags: who applies the workaround. More flags may be added for
+	 * other agents, like the firmware.
+	 *
+	 *  - %DRM_XE_WORKAROUND_FLAG_KMD - the kernel driver applies it
+	 */
+	__u32 flags;
+#define DRM_XE_WORKAROUND_FLAG_KMD	(1 << 0)
+
+	/** @pad: MBZ */
+	__u32 pad;
+};
+
+/**
+ * struct drm_xe_query_workarounds - List of workarounds applied on the device
+ *
+ * If a query is made with a struct drm_xe_device_query where .query
+ * is equal to %DRM_XE_DEVICE_QUERY_WORKAROUNDS, then the reply uses
+ * struct drm_xe_query_workarounds in .data.
+ *
+ * Some workarounds are split between the kernel and userspace. This lists
+ * the workarounds applied below userspace and who applies each of them.
+ *
+ * On a SR-IOV VF, the workarounds applied by the PF driver are not listed.
+ */
+struct drm_xe_query_workarounds {
+	/** @num_workarounds: number of entries in @workarounds */
+	__u32 num_workarounds;
+
+	/** @pad: MBZ */
+	__u32 pad;
+
+	/** @workarounds: the workarounds, in ascending order of id */
+	struct drm_xe_workaround workarounds[];
+};
+
 /**
  * struct drm_xe_madvise - Input of &DRM_IOCTL_XE_MADVISE
  *
-- 
2.56.0

