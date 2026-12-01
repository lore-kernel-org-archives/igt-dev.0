Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1A8606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DI/AHCwv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8702C10E1EC;
	Tue,  1 Dec 2026 01:20:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F260910E0E2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087655; x=1827623655;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=0Y0sWBYWs3zDrfSxdrsAtZXKgd+CB4aB8diBcOTF5QY=;
 b=DI/AHCwv5B2oVu830PQBEUSivR1LD2P6bFIoQFiNxe4Psr5rqfTVrgpO
 oL97STsZ01sB7mFvjaLdMmQYGRWZ932ry8vbrrOrosElwwyGiSAK+zrtm
 1NCAD/SM/ZvpeZPkYTzVuS/UZpscDwyK5sJthfwk6AfCAlN8duIXKukKz
 +p+YqQbEyMwekNGeKcmEy6OaZMRbyZ6s/PGuPfMS6BNDGoKFETaYlr+wH
 PMM6VZzqpY/OQHy+dLg2VInUjqd8E33Z7JxHPaJcnThhdPUecFTFc+ZTg
 R74UmGMPfyowwwIwJi9UOAMEnxweICZGpiUDtWaG7ZEcdp2oRhzURBe4a g==;
X-CSE-ConnectionGUID: 3Xq6RQ6qR/KmF2yr/9pq3A==
X-CSE-MsgGUID: 32hl0QkdQOWJABTgF0Pikg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4826937"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4826937"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:15 -0800
X-CSE-ConnectionGUID: hJl4gD+QRXWDLAE5dIOwIg==
X-CSE-MsgGUID: yDQsGvMETfilcyvv6KZA3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12886583"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:15 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:14 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:14 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.59) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cLAtJfeC4RTf7LbdVfAkOAwdSwnOldZghKhnSuGzb/kdtOADgV+umE9FBJn985IzxZPhLBIQo+m9fy5mmEWCDDaxOSRG0Lhvv+cBwKByoagQcxqIQVVx3LTgmzd+Ko0tQ1TLXoGKAOcjGtlH+xdmv9nHiOnRfKW5eT5qezNCh/7kbi1xPd484wAAJ09J5gpDZVkEIR5tFhBcpYmZTxOHMUAvqVuToNAXlR2Lr96K1U3k/Q1W6ViYGfaGhHkqFaDRwL9yM+C0Xp/DnSb2r3O9rQkC3alAbVyNEmbAXlt2Ye7KyLDM8fr8IeQPnjR4kE6dRWWgRbegbVjk/VmTCRPu5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Y0sWBYWs3zDrfSxdrsAtZXKgd+CB4aB8diBcOTF5QY=;
 b=xBUHo3gS03LPJkV77/GWkw5/bG1S55TZ5M3O5u9JbYVa6o4klaEuSlsa5J9calCuFMczZ8Xq8oE+1jZ6ES3oM9NFbXGKxldnhYeLuvMh3C4+iAKhoa6iHXsERxJvC0iwTGYtO7dQcqsU85Y92RHb3ujNiUIrNKF2ucMZe3aJoq+B3ZJEeiXR6XmBCNXOjLYWxjijhCZdkpquo2ArFB1MjmnqIKPi76zqgnxi/1AXu9Z/dcENsN1eVjOZumMzxm9LQfTyGZKF9XDSDILQZwv50eNZqPrRXE4PXxPBcqXkFVYpYX2Qj51JhoG1B4fRdgY5HjxbR6NF6XzWi1B7ki3ARA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:12 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:12 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 04/11] tools/drm_ras: Add a DRM RAS netlink tool
Date: Mon, 30 Nov 2026 20:13:59 -0500
Message-ID: <ae6ae86b67911f6a2411b630a5c21ce7ef7bffdc.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY5PR17CA0059.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d0ad54e-a6c2-41dd-a42a-08df4f48686f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261022113327099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: gtvUFlAoPDC1W7Yw7h9G53+yIXEVav8b4MlPFcFFllhFehhculVGmiOriM+K+b5Qa9N0Iyewu2gL/+lIdxHa4DoTxNE4oBTBC6WswdzYMC5pwQ2uifmqsyoX4jg7/CTWUF6IF9Sj5kitKVFVyP9WWWKi5wsINZ7sBQTrb6/TYKARyql2BcPbceIlFEc0OBbMEk+xLkMdl9GPrGg8OgkTjkFcnbuTUXIHdgSiBDzf9ppgSh1TrQnlLfuV0EsJLUPsQHLF4gK+jImmmGVZq4j3hu9l/hWFbttdSQy6VOOb7V3/M5rHmMqyN6y8MhSpxWlXHoSWguw+xfsN16bAynHg/5/15tmHtqMTk4lcPUiQPZyTi9tCe0a1k4XitGQO1OPkKEa3spRqmne7xSGKwOfSyy10c8Z50RpWqF1jV6dw5xwIYSRK54SkCk2Ef/jfGzIXcheSScwEI8F9fvbSd4g7p122Z+UbNhhuFMf0hpKYhHejKnULeL6m1mm6qBXc9I2LFqaU1yaFLf5vKbL8qg26exKMbLJOuNwlDf7Puy4oxDToQSO2zLhyjSW6PSo0qn+4Qu3+P8edxwysTMPjPUfZliM+FGIPPgXyUnW5ZAy3q2Q8QybIi4oSOlNHuhkRfCqWvWyPbFEaBLB05MAXibHTVaH3vlOPA7si7qmqod560xw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022113327099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0dYK3NTcUtBV05GRm9ZY1AvbVdIZ3pKQzlMMlNBbEZyeDc0MVF2Rm1PVml1?=
 =?utf-8?B?Vkd5eTVUTjk0b0pUV3JCeGZZMmwxTEFlM1J1TXd2N1liRDBPaW1BeTVTQXlF?=
 =?utf-8?B?NmNmZ0lwK2JIdGRwemVVbmtXVEllMmsxdFVhK1phK2Nrcnpabk41ME1obkJI?=
 =?utf-8?B?MVFRSTV1OWR5NHJtRmJ1ZGlnLy96b1l1ck0zQ1p2OTQ1b0VmUit3Q1B6K3Y4?=
 =?utf-8?B?em9lRmxrYnJWMVdvQ2gyeFZuME9hak1HdHlXN1lGdDFueWNBSjd1QTJ5VkNV?=
 =?utf-8?B?dmVzMjJ3ZVNBL0J4RS9ZWW5lUlJrVnZIQXB4SjRWdnUvYnRXYjZHWXRFTkgv?=
 =?utf-8?B?OSt3WDRRaTlKN0xTL3IwTWZuREVGQVJGa1E1TTVzdEJmVDRLeWxhTzRBVGlx?=
 =?utf-8?B?YjlGc0JaZHQ4VHEzenFBbGRqZTE4enI4SE15Tm1QOE1qNWVBTlMzRTI4ZUVV?=
 =?utf-8?B?bDhHOXhqaDlJZjZmdGgvaHVLZkZyM0JPNTBFblFpd0NtaTNTaHFuRTlhVGFk?=
 =?utf-8?B?Wjh4T2lMRzlSb2NBWVpsZG5DaTF1YS8wOFBISCtTaW15NEl3SDlyMmRydVRH?=
 =?utf-8?B?YW41dUVhcHN1blNxZTY2cnhJVFZBZERob1N5Ujgrd0NJOGZTWnVGRnc1MEN2?=
 =?utf-8?B?QWFhZ09FdExFTGtNdlBaRTM3WUM4cm1uQ08wTldqa1c4M1NyaStwTDF0Rmpj?=
 =?utf-8?B?dHppYUI0ejVqTEZLSW1na0VTRmdZNUxSdVVIeWlZRDBmYUZXNy9qZVlUckQ5?=
 =?utf-8?B?VnpzY0Qzblh4MW12SCtpT1BiS2NSMVFldmlGNkFMNVdVYm5LZ1hZWHBRUFlJ?=
 =?utf-8?B?T0d0SHk1aVZRUDByaWVxS1hHM1l3WFB3ZDBYL1hFT2tKZUZKSXF1Y1VFRVk3?=
 =?utf-8?B?RDBCV3BGYnZqaHQySGx1NmNxTTBVRW42ZHpQblh2TjBFaEJPdk4rbGUvaStT?=
 =?utf-8?B?dldTSURMdDUrUWp1cXdadjVWK1RxTjFpS2d4WWpscUFsajcyQXlhKzBRNUNW?=
 =?utf-8?B?Rml2dXppWUJDLysvK3pmM0FzV2llVmc4OXcrczMwdjlTOGRjakJoM2xGOW5G?=
 =?utf-8?B?RTBnc0Q2VVArZitjRnhWU3Qwc0VPQmE4TUFBb1cwL2E4V21QaDAvK3NGUlBo?=
 =?utf-8?B?bUY4Umk0Nkd0QjlWVkxhYjNZYk0raGFqekl5ZUwyYksyeUFsb3F5aUlaNXhL?=
 =?utf-8?B?WStiU2RCdXVXem1CWk14TUIxMzE0NTRlV3pHcUhlbDFhYzFjUHVidDRVVysw?=
 =?utf-8?B?Y3Z2N25NWndsMEVKaVF1dDI4YjVhazlTYlptUFdKaVRIM0ttQWdONm5NNGN5?=
 =?utf-8?B?MGZGT1lldi85Ymw3VjRnU050dFdYZEloSks2NUZwN0RCVFd5bFFNU1FjOVBk?=
 =?utf-8?B?dllJdDc4SmJDY29kYjBrdWJQQUZDME5kYUlaWHN3OHNSZ3ZqcUxMNHpLeEtt?=
 =?utf-8?B?RWhBRzFoOGs4TWJXUEtNbnNIMnMwV1NwZVBESy9tSnJzWUhuZ3FQQVllWFdp?=
 =?utf-8?B?ay94eUlrYlpWYyt3aGxZTDNjcCtJeTYwUFhONVIxZWFZQUlTcno2V1Bwb2JZ?=
 =?utf-8?B?emY3Q2daUlBnMjJEbHV0MHYwSDRYWXFRNnBFU3o3SDUwbkZNWEtuMitHZEsw?=
 =?utf-8?B?RitLSzExVmw2VmVscURYak1jWGFhQkl4N2J2d2cwZlB1WGJXVFJER0ZSdTdp?=
 =?utf-8?B?TitWcXkwVmpVL0plTkh5ZllwSlJ6T2M4bHZRcnNOc0lMMmhtbW5lemRVQnpR?=
 =?utf-8?B?dkovcGdEbHN3TWZDNjJsbnRkSS8xQmVIYzF3Z040eEMzWlZqREdwcFpFWXVE?=
 =?utf-8?B?YnNPZWZUcWxlMzZvMmVtL0Y5SEJXTEFzenREN0p0anpBVEZsU1RJRWpNYU03?=
 =?utf-8?B?QWowQzFVZ2RGalFEWm5xN0hBcHVSb2lPSnBhUDRabFFpY0lZUitBS1Z3L3lk?=
 =?utf-8?B?NmtWZ0NzN0Z4NjVzRjV2bWdjTUtDejdDeS9peTRibHJReFgrWUFPZXR1bVNP?=
 =?utf-8?B?aHh3ajZJZitBQW8xK0hCVXFTT01xVDBHNzROaHhOV2djNDZ4RWw5Z0Vaem1D?=
 =?utf-8?B?VnJyMmVuaDJiaTVjcWtSNEN0MitKTkhmeVdVNEVlZm9NSWJWZzlTUGVaMnJ5?=
 =?utf-8?B?SnZCVFRGVjYvdGJaTW4zZHgrMWlEZmEvZlkzZjRSN3UyYnA3bmpsS3NrWlBq?=
 =?utf-8?B?MmR5U3dYcUJuQUtuTFdPR0pMSHJnL2E3Q0NvT0JHZzViZTJ6YmlWSVBTdjJn?=
 =?utf-8?B?NE5yaXRnaHp0UmFWSTA5MDhnYjA3UVVycmdFV0xRTFcwWWNvcVRSL3RXV2lm?=
 =?utf-8?B?SG1ad1N0V2w3cVRLWmVCN2F1MWRMbFBzUEtTUUJlM2k3a3BFWnBIdz09?=
X-Exchange-RoutingPolicyChecked: kB4relsqYAIObcYsDm/bWS3S88AB0FcawsmF/NPTNv9xvl2GYO3OadBFGyUaHwXj94q09XqyKAL1Z4bKynXSziaqVMlzzkjfwL1wgcIWOOqW5+2jwvIgGgbYJoiC5cmeNrCMDuUxnKUb/VhqqVeZ6htsV7ACuiQUkYTMlu++Td+a9jrIT7O5D9P0DXKetQIBzUEKszDRM5rMfkAtV5uZ20AkYhJRWWv1LEr6AgwCVx9Q/GXOTR8gPKU9pEJ/56G5PgCbElcyzxa8JcmW55KLK7p93w3kyBM+sHzMfQNSRdweNh4OuaycMcEJvek2LE7RMrwaF99xRBeNUrM1ichB6Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d0ad54e-a6c2-41dd-a42a-08df4f48686f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:12.0202 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Go6FxYMSe6D3jOENdZKEeLs6ph0g5tmMU+1xBPkMEusVFHd+QRPqSGIMG7kCznOIoWYy9jMPBTym9CpEW+wwtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7374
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

List the drm-ras nodes, and show the error counters of a given node:

  # drm_ras
  0	0000:03:00.0	correctable-errors	error-counter
  1	0000:03:00.0	uncorrectable-errors	error-counter
  # drm_ras -n 0
  1	core-compute	0
  2	soc-internal	0

v5:
 - Link only the drm-ras netlink library and the tool stubs, not the
   whole igt library (Kamil).
 - Drop drmtest.h for a local ARRAY_SIZE, and include stdbool.h and
   stdint.h (Kamil, Sebastian).

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 lib/meson.build   |  11 +++++
 tools/drm_ras.c   | 109 ++++++++++++++++++++++++++++++++++++++++++++++
 tools/meson.build |   7 +++
 3 files changed, 127 insertions(+)
 create mode 100644 tools/drm_ras.c

diff --git a/lib/meson.build b/lib/meson.build
index 3848db03b..ab94083b8 100644
--- a/lib/meson.build
+++ b/lib/meson.build
@@ -474,6 +474,17 @@ lib_igt_drm_fdinfo_build = static_library('igt_drm_fdinfo',
 lib_igt_drm_fdinfo = declare_dependency(link_with : lib_igt_drm_fdinfo_build,
 				  include_directories : inc)
 
+if have_libnl
+	lib_igt_drm_ras_nl_build = static_library('igt_drm_ras_nl',
+		['igt_drm_ras_nl.c'],
+		dependencies : [libnl, libnl_genl],
+		include_directories : inc)
+
+	lib_igt_drm_ras_nl = declare_dependency(link_with : lib_igt_drm_ras_nl_build,
+						dependencies : [libnl, libnl_genl],
+						include_directories : inc)
+endif
+
 lib_igt_profiling_build = static_library('igt_profiling',
 	['igt_profiling.c'],
 	include_directories : inc)
diff --git a/tools/drm_ras.c b/tools/drm_ras.c
new file mode 100644
index 000000000..f70970319
--- /dev/null
+++ b/tools/drm_ras.c
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <errno.h>
+#include <getopt.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include "igt_drm_ras_nl.h"
+
+#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+
+static const char * const node_types[] = {
+	[DRM_RAS_NODE_TYPE_ERROR_COUNTER] = "error-counter",
+};
+
+#define name_of(names, i) \
+	((i) < ARRAY_SIZE(names) && (names)[i] ? (names)[i] : "unknown")
+
+static void print_node(const struct igt_drm_ras_node *node, void *data)
+{
+	printf("%u\t%s\t%s\t%s\n", node->id, node->device_name, node->node_name,
+	       name_of(node_types, node->type));
+}
+
+static void find_node(const struct igt_drm_ras_node *node, void *data)
+{
+	struct igt_drm_ras_node *found = data;
+
+	if (node->id == found->id)
+		*found = *node;
+}
+
+static void print_error_counter(const struct igt_drm_ras_error_counter *counter, void *data)
+{
+	printf("%u\t%s\t%u\n", counter->id, counter->name, counter->value);
+}
+
+static int show_node(struct igt_drm_ras_nl_context *ctx, uint32_t id)
+{
+	struct igt_drm_ras_node node = { .id = id };
+	int ret;
+
+	ret = igt_drm_ras_nl_list_nodes(ctx, find_node, &node);
+	if (ret)
+		return ret;
+
+	switch (node.type) {
+	case 0:
+		return -ENOENT;
+	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
+		return igt_drm_ras_nl_list_error_counters(ctx, id, print_error_counter, NULL);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static void usage(const char *name)
+{
+	printf("Usage: %s [-n <node-id>]\n"
+	       "List the DRM RAS nodes, or show the content of one node.\n"
+	       "  -n, --node <node-id>  show the error counters of a node\n"
+	       "  -h, --help            show this help\n", name);
+}
+
+int main(int argc, char **argv)
+{
+	static const struct option opts[] = {
+		{ "node", required_argument, NULL, 'n' },
+		{ "help", no_argument, NULL, 'h' },
+		{ }
+	};
+	struct igt_drm_ras_nl_context ctx;
+	long node = -1;
+	int c, ret;
+
+	while ((c = getopt_long(argc, argv, "n:h", opts, NULL)) != -1) {
+		switch (c) {
+		case 'n':
+			node = strtol(optarg, NULL, 0);
+			break;
+		case 'h':
+			usage(argv[0]);
+			return EXIT_SUCCESS;
+		default:
+			usage(argv[0]);
+			return EXIT_FAILURE;
+		}
+	}
+
+	if (igt_drm_ras_nl_init(&ctx))
+		return EXIT_FAILURE;
+
+	ret = node < 0 ? igt_drm_ras_nl_list_nodes(&ctx, print_node, NULL) :
+			 show_node(&ctx, node);
+	if (ret)
+		fprintf(stderr, "%s\n", strerror(-ret));
+	else if (ctx.dump_interrupted)
+		fprintf(stderr, "List changed while reading, rerun for a consistent view\n");
+
+	igt_drm_ras_nl_cleanup(&ctx);
+
+	return ret ? EXIT_FAILURE : EXIT_SUCCESS;
+}
diff --git a/tools/meson.build b/tools/meson.build
index 68c31da92..1d4eef7dc 100644
--- a/tools/meson.build
+++ b/tools/meson.build
@@ -38,6 +38,13 @@ foreach prog : tools_progs
 		   install : true)
 endforeach
 
+if have_libnl
+	executable('drm_ras', 'drm_ras.c',
+		   dependencies : [lib_igt_drm_ras_nl, lib_igt_tools_stub],
+		   install_rpath : bindir_rpathdir,
+		   install : true)
+endif
+
 executable('igt_stats', 'igt_stats.c',
 	   dependencies : [lib_igt_stats, lib_igt_tools_stub, math],
 	   install_rpath : bindir_rpathdir,
-- 
2.56.0

