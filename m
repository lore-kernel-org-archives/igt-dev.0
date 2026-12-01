Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A420B606A320
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZd8bzMI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BB1010E088;
	Tue,  1 Dec 2026 01:17:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B57AC10E088
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087653; x=1827623653;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=nCoXe3G5i8A2J3+KrMs4nF5aq2cWVp2132DsNHcD3OQ=;
 b=PZd8bzMI6z+Kx3vVnJppBJsmmiap9j6PqYmE2SCX65pO58P1tjTN8ssT
 h99UsDTMAr7PZK4hgntOoCM4Ny+K3exxWoIXZvtou/bgagHvH1NUKWxsf
 9FUNh9Lo/PlfZZFD1MiMB1FXW2smjgL/q7nsc2eNzrXdDXs2+NihDTB0N
 +FgljUU4TJ6lkH2gL9YdFGVgQEUGgFucuatynGlPKv/UW40FsFzLQ2C7p
 t2OLqNl+ZIjuzgUXsgVCD7KQIK35h3/81Br3yGaVKfihUtZSbuQqHbPEq
 M1tBBvIOTrndQwuMDPMJpp9+Kajk0glqGmGLfK8+X3lGLPftBBKrk1EQf A==;
X-CSE-ConnectionGUID: 7+OWSJE6RFmAgGS2wB6Wbw==
X-CSE-MsgGUID: 9HQZe+EbTqW5ni1RGh2y3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4826932"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4826932"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:13 -0800
X-CSE-ConnectionGUID: BrDJWLg0SgunhzMcQ0R4Zg==
X-CSE-MsgGUID: TQZcHqKWRW+3E4codpW8xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12886579"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:12 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:11 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.56)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jEcxQ040jGN4EaW1DHvhcrXYEkvYnWPmMYf79WO/9AAbjbOHn8rzXbIZaB2Ix8CxhpS7rF2x2BNXhAyqRs3qqJH66T+8vtkq46ZDjDiWX1YoG+Q3td4NIp0E4zwrS6a6muA479DfoIWiHNz7FlZZt89W49N3L2PFNtLbAHrrHCKudUl4HGMxZgp9P98GITR4JI+mPdv7n079zBl71tfNYYu4ybKeZT9fwjIZxTmgY45h8sQaOygxpEpSFDWM6sb6rG+Iw11aCJyY5ZJrZiLPzmfofJf06Mj7Px13ZXNMsLyPofUX4GXlYvUR9ArFyBwK6P36CtSCJVAEAH/w2BDokg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nCoXe3G5i8A2J3+KrMs4nF5aq2cWVp2132DsNHcD3OQ=;
 b=PdZNnhUVDbs1tPItxcRQs9vXT9uKoKmnx9tjrs0OBik2Q30OJUQcigY24ZmuXG5mBpna+3TqiHgyc5eZOgNS5rCWEsRMv42uA9i6t3hVQG62sunVY6LyfpG/P/CEE1THy4DuncU76N0Oj13ybEzeS3Bym3FEnrfIL1W0N59PoZalghjSkubBzhZsQWaCNDgLu81EoPMI3njPhxlVyMKLQVUha97ohD0K5XUue6twGH6IOv42hkCpt+jTFPvbkLkY+w0fC4R4Kheg2Nh/aDdxcLimHppotMjX/lCclQkniUsHSeUN6PqmIK0g9ZzF5vEy5ff6vsy0h0o28+akinwTsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:09 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:09 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 03/11] lib/igt_tools_stub: Do not print debug messages
Date: Mon, 30 Nov 2026 20:13:58 -0500
Message-ID: <7386ed7b08cf0b4d38d3f76f08c46702c4d2cbd2.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR17CA0045.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 04c91ba4-5996-409d-8b12-08df4f4866d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Gt025PCHBLQRFCo/MvVkdEPP6TgtGKIwFs3NwaCCo4dd+a5xgahvuAqGXB3UP1eZsuLJHncDakd9LsZcxTzOWN86oSUUT5xlN4QyT7rDazBucfqBmbwQIsStyXnjQHHYIwZLlKunE9TRXVJq5HEAHVtmHytN21H+veDOEPHuhRIiUQUHs21CcRQ5LEO5HjEOy5z16T/Mqtvk3Y3Max/emtU3hyxm0yKg6j6nt+dqrhigmHobNYUrxUHSSo+JoTvSv0tdXHl0blRvjmjLzBQL4b79KMYw86bOvHBIywgLp7XXKU1QJJEPnc4z/hhDnELkFfvwRfy0zKkN94LHP4uRVw/URG/ZNCoAweENEF0YmmubnOuzuzeX3HBcIMhDe2OyHPjSgu+3we38IbElH4cw0I1DYbPu8zJnMQKDUMDbfyXnuLqw2jIflic2QM6ht3XWVUUNSBMtSI7SBbi8VfrAAHZaeZI39RDNFj1uJ/20mXwYT30XUJ1bkTWoRI+ndkPpCu8SG9wZ9MUDRyAEG3RBbtG5onCsgKeAfveLG48BFbjeGmgOfCmCraCNLjOppJNl21sum/upcMP0FkzDbO05/FIhPIZdFyegZCqskQL9d/w7xGGz7jTg9NH7OIYC0J0FAlW2OC/r8fqR4h9fTnCbrBGDaqi6ARXI+li3nM8fQio=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gEPkEDinCuOHs5qheWEqGB2lridMgvyvrC7Vit00HM4KC6xQF8o66KPcXcHJ?=
 =?us-ascii?Q?cp96VAkDHe19wiQEKTa9q/RySGel79krcaolq1VsrksbKG3mOfBnIcXwBI4S?=
 =?us-ascii?Q?yW2JvXuJ229zp8Ya9FAn1I4NhOoy3KSYuiPATgccTJj7N/zqp4fQPZaJZwA7?=
 =?us-ascii?Q?nemdsbcp87R8lP21S7WvcIBQM1DCerQVWQWU8xa4GtmSJE7KFpZQkEwSmMhv?=
 =?us-ascii?Q?DW18ZCOCeP0wwbPRgEXvnuzrPSJ8g/ITZrpf+WIP1c9xE59OvIupbu9t4ino?=
 =?us-ascii?Q?QYOh8x3F4uOwBwgaEc9GFxMt9cttKiYNjL9tEG6ZkYeut5qTkfoNgdMJU5jP?=
 =?us-ascii?Q?eNglWvmsYSCb25VSjsZSSfwUcKRXK+ExiNe5H/Skl83IU/nJkAYyRhJAnEKa?=
 =?us-ascii?Q?yTZLjYccDWqgKu26ftKPCNGwPW9gPdpj27b3b7ukB54sFOmV0eezs5D12IPo?=
 =?us-ascii?Q?OtlgPow8TpTx4QiqSNJ8kUyehrgB/+FRHNR/WsERqvZzaBUP9rrUzYmcMfdf?=
 =?us-ascii?Q?5ZXY9Af9kE5b6ObyuQ33QqfK0zsJhmJ9xoT9FOu8D730O96I5amdiwaj09bK?=
 =?us-ascii?Q?u8bfbMQy0/+cB4RgtemmTl9CIqUQp3APvqXKCzdjbDM8JQN/VaZ9oweShl1+?=
 =?us-ascii?Q?YEmlOhDLULSbhlZAPH5/lk7sYKNeIq9P721KqbXa0fW/lRIjR2M32LGf/N9I?=
 =?us-ascii?Q?oOb1Y026hTkjcONMMzW6agWdLSPozruxcQllQlRdyNy9ukrtGmowiD3WhLSI?=
 =?us-ascii?Q?6eGdVI8kwABHcxOB70+oirmFSmP3ud9laNcJOMGaYK5uVxCWA2cigtTtI8Qo?=
 =?us-ascii?Q?bDNlqFXi1h3i8EF+leg1nlLXf6ZQEa/oCn/L8xnQ3aJWTg+7txI7iO9+NsBN?=
 =?us-ascii?Q?YEP9fZT21W7jwIFYPFVDye1rmCeK1SOz2nPHPsqhH8LTr2uWcfG+3sgdonZl?=
 =?us-ascii?Q?qWNEr35tmzgdi7d8Nku+8rGWfy7rNHPGAEOqe179OFcDdwF4/upAUnQTJbu5?=
 =?us-ascii?Q?zN6AcTmTA7XHeNFgEW6VNYfNerGwtVcjHhogVlHBjhZ2L/GiX6nWEOR+zJua?=
 =?us-ascii?Q?OvybrwkiZQsx7oabtntmm+/1pfmqLt+c+A5EY1eRWzm5bhOz6Kd4xTRYuyhj?=
 =?us-ascii?Q?TrcZ4A3PzkGLfdPmyCDhWxeaakGyUwi9mGxiycKHXrrPNgAzTzbVNy0aVAfL?=
 =?us-ascii?Q?wpTGC68aZCuSZgcLx42Gu2KBAGj8qZWkh7rMBvqz1YvL1HGks3bRYy9gFYbh?=
 =?us-ascii?Q?IsYPu8jJAga4s8upiIY0sIf6YM9GIzn+oXf8o5b1208KG3i5nVI9vsEalKai?=
 =?us-ascii?Q?D4gSdGzuN+RWeGCZdxcWdLW4FsqiR0l858BlQ+oIv5EdI1Mgn+HN6bDQonhH?=
 =?us-ascii?Q?zykp9y/LC78qzQYjm2iAuDsKjnD8Nz07qPV8ibqwiyN4cIU811qdEe9Kki/8?=
 =?us-ascii?Q?22P69i6Rwb68G1F7KF9V07t8SPXyaDXmNlrpgpFgAKb51djSqJjiT/Sybt4O?=
 =?us-ascii?Q?DPVV2hrs4X2kHM1DkahBo6PKeu41mR2tgmC05QeD64iZkj8d5PQUu+Dzke1N?=
 =?us-ascii?Q?h8D4kOkQ2h8lvt2Nr8Xp4dqH3HBdjxiemyWVUAkxS9qGjYl8lDSmpKLcCaQQ?=
 =?us-ascii?Q?u8yyqnR9akT5+RKHRDMddFuYOlD5KsbGx8P5A94EEfa6xqxEjpu+yNTXbz3u?=
 =?us-ascii?Q?DPsa+q54Gg5MaqUEoNlgJFqcWopl9Kkh1ov78nZJURu2wHDMb5PuYhbcrNdP?=
 =?us-ascii?Q?iqgM3L1pgw=3D=3D?=
X-Exchange-RoutingPolicyChecked: KoDG+nr8qAaKAzv47nhxf9LZTAiiSzaHhlTFqhMHefxHCkKEMvhqH3Irrjr8dXi+/Gpc1pETsD2MpVrB6nQa0yKcuW5UmgWsmmJ33WZ1WRH1wQT/ekC5qi7c0BPQZv7Wgp3QMrjdT0me/zkP842wDcPVi+CAPFQhASVje2CbVrU06287HS79C3ZDR6/S0Mk5W/6YEU4axlaDkHkboRiYNoAZzFAwdw3pFocDxfXOOiNfMo3wEstOZgMMY3m2L76z6mBBXCCiG9P68WG2/G9En6m8tTdEQula4jxkbcp9uG/yntCJkJkWJ8xD7ZNiRcibLlbidi2G+IQjysB/WqjkIA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 04c91ba4-5996-409d-8b12-08df4f4866d8
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:09.3688 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hoi/Cgl+Ceplyeqla0kIV5mXuPzlvZ4X/6R2Orkfz16SeYxiU+1TTXsIgQeWAz2w+yVSJWn/oACo+ScANdmUkg==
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

The tool stub prints every igt_log() message, so tools linking library
code also print its debug messages, which the igt library only prints
with --debug. Skip them, which also quiets lsgpu.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 lib/igt_tools_stub.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/igt_tools_stub.c b/lib/igt_tools_stub.c
index ca1e07407..54ddac9d9 100644
--- a/lib/igt_tools_stub.c
+++ b/lib/igt_tools_stub.c
@@ -42,11 +42,14 @@ struct pci_device;
 
 int igt_open_forcewake_handle_for_pcidev(const struct pci_device *pci_dev);
 
-/* Stub for igt_log: print message to stderr; domain and log level are ignored. */
+/* Stub for igt_log: print message to stderr, except debug ones; domain is ignored. */
 void igt_log(const char *domain, enum igt_log_level level, const char *format, ...)
 {
 	va_list args;
 
+	if (level == IGT_LOG_DEBUG)
+		return;
+
 	va_start(args, format);
 	vfprintf(stderr, format, args);
 	va_end(args);
-- 
2.56.0

