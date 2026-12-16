Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C81D606A322
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 11:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H78t7R7x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F000010E1D7;
	Wed, 16 Dec 2026 11:29:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 689FE10E2F5
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 11:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797420526; x=1828956526;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=RP3leSN/hJdg60PGV1aiLD6Be7jv+1awa9fnlubnjxo=;
 b=H78t7R7xGfP9o2XKRi2NeYZFBJA8KMqeafSzI9wkEsR/+2L1ElY74B4i
 KpAGsw0q28uIIhvjiAP18vzMUbfIjq8smvPbSHP/kt7DEr8doZXZ1lVpn
 20TwrZUPpMA3hYIKZfL4f0r1kajQ/0Ow3jESiBLi/g7H5DuNCdJDJfs6X
 lwGsrvoVcWPGyBTH2rT0ITgp5wkUafYnjHJXIqUihya98Ili9igadxmEj
 jR+a8gqD6cAQndPTsp03Ruq986e/sMG2in1bJC/ERb7EemLPnlNIbw6G1
 KQ66zK0W3/t/4YyppnRSYxfn2gmP9Q7L3lHeISghPvxoinyK58bCK4+17 A==;
X-CSE-ConnectionGUID: QeKKzygTTaGX045FGSWwiA==
X-CSE-MsgGUID: +JBHUMT+Qq2BnmNRARk9Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="714341"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="714341"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:28:46 -0800
X-CSE-ConnectionGUID: pcAxnE+YQzyUlxgIGRPQJg==
X-CSE-MsgGUID: ClhRiyt1R/GhUZ2xlpMT9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18943830"
Received: from soc-5cg43972f8.clients.intel.com (HELO [172.28.182.47])
 ([172.28.182.47])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:28:44 -0800
Message-ID: <48d3f31e-4d20-4fc8-9085-044657425744@linux.intel.com>
Date: Wed, 16 Dec 2026 12:28:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] tests/intel/xe_exec_reset: Wait for async GT reset
 before exiting
To: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Cc: igt-dev@lists.freedesktop.org, jakub1.kolakowski@intel.com
References: <20261215162003.3822637-1-marcin.bernatowicz@linux.intel.com>
 <20261216103546.w5r7vfcqrbruaruw@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261216103546.w5r7vfcqrbruaruw@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/16/2026 11:35 AM, Piotr Piórkowski wrote:
> Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-15 17:20:03 +0100]:
>> The gt_reset() helper periodically queues asynchronous GT resets.
>> After its threads are joined, the final reset may still be queued or
>> running when the test exits, which may impact subsequent tests.
>>
>> Issue a synchronous reset after joining the threads to wait for the GT
>> reset worker to finish. This may trigger an extra reset if none is
>> pending, but leaves none pending on test exit. Skip this for
>> RESET_SYNC_MODE, where resets are already synchronous, and
>> FAULT_INJECT_STRESS, which may wedge the device.
>>
>> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9975
>> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
>> Suggested-by: Piotr Piorkowski <piotr.piorkowski@intel.com>
>> Cc: Jakub Kolakowski <jakub1.kolakowski@intel.com>
>> Cc: Piotr Piorkowski <piotr.piorkowski@intel.com>
> Nit: Suggested-by usually goes before Signed-off-by.
Ok
>
>> ---
>>   tests/intel/xe_exec_reset.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/tests/intel/xe_exec_reset.c b/tests/intel/xe_exec_reset.c
>> index 2dda4a907..923df21ca 100644
>> --- a/tests/intel/xe_exec_reset.c
>> +++ b/tests/intel/xe_exec_reset.c
>> @@ -1031,6 +1031,9 @@ gt_reset(int fd, int gt, int n_threads, int n_sec, unsigned int flags)
>>   	for (i = 0; i < n_threads; i++)
>>   		pthread_join(threads[i].thread, NULL);
>>   
>> +	if (!(flags & (FAULT_INJECT_STRESS | RESET_SYNC_MODE)))
>> +		xe_force_gt_reset_sync(fd, gt);
>> +
> This looks good. force_reset_sync doesn't queue a new reset if one is
> already in flight, and then waits for the reset worker, so the last
> async reset is always done before the test exits.
>
> Optional: if the test fails before this point, the pending reset can
> still leak into the next test. Doing the sync reset from an exit handler
> would cover that too, but it's not needed for the CI failure this fixes.
Thanks! Kept it inline since it covers the CI failure. A handler would 
also cover the failure path,
but it's a bit more work (statics, non-asserting reset, stopping the 
reset thread first),
so happy to do it as a follow-up.
>
> Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
>>   	igt_info("number of resets %d, submissions %d, submit fails %d vm_recreate %d\n",
>>   		 num_reset, num_submit, num_submit_fail, num_vm_recreate);
>>   
>> -- 
>> 2.53.0
>>
