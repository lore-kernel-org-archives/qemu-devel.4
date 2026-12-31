Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18AD606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=PG6S1Fht
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjCOi-0001qS-SQ; Thu, 31 Dec 2026 04:24:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xjCOZ-0001pW-6t; Thu, 31 Dec 2026 04:24:28 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xjCOV-0005YB-0K; Thu, 31 Dec 2026 04:24:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798709043; bh=f7iSAgS/X/IBKG3d5TGrZ5QdfSSmMpBl3EosMNhHKjM=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=PG6S1FhtLBCvVHzYiGlXwTzhSeZJ5VONOl407uicUiRdLyoRV6MhPRRAN4pb/L2EV
 Qh77TVYZ8D6URJcrUQTAZ3H0ayFb2umpxr8vJpT01m/iDBg/UjdLNBvwVIR+iFvuTs
 pSMm3gKj2vibF2abvf92DSWEhYwkHwXWyEtAW3ic=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Thu, 31 Dec 2026 10:24:03 +0100 (CET)
X-EA-Auth: Rglp1f+ExVjz05lzYFWN/6CcxOVnarIwKPKmaT+CjVTL72jCpqgtS59AhwAEnIdHwPo0fF+oo+Pf5Oy+F2TAtQKF39AGf8na
Message-ID: <d5946659-69c9-49b2-879c-ebe9b3d85307@mailo.com>
Date: Thu, 31 Dec 2026 10:24:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] lsi53c895 driver fixes
Content-Language: en-US
To: Michael Tokarev <mjt@tls.msk.ru>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org, Helge Deller <deller@gmx.de>
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261221140639.16586-1-philmd@mailo.com>
 <047b387d-4c78-4426-87fc-d3908f8e3929@tls.msk.ru>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <047b387d-4c78-4426-87fc-d3908f8e3929@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/26 02:46, Michael Tokarev wrote:
> On 12/21/26 17:06, Philippe Mathieu-Daudé wrote:
>> v2: split in logical changes, simplify descriptions
>>
>> v1: https://lore.kernel.org/qemu-devel/20261216214817.24679-1- 
>> deller@kernel.org/
>>
>> Craig Lalley (7):
>>    hw/scsi/lsi53c895a: Factor out lsi_reset_operating_registers()
>>    hw/scsi/lsi53c895a: Do not reset SCSI bus on ISTAT0.SRST
>>    hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
>>    hw/scsi/lsi53c895a: Return SFBR on reads of register 0x08
>>    hw/scsi/lsi53c895a: Implement the general-purpose timer
>>    hw/scsi/lsi53c895a: Do not execute Select while STO is latched
>>    tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST
>>
>>   hw/scsi/lsi53c895a.c               | 184 ++++++++++++++++++++++++++---
>>   tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++
>>   hw/scsi/trace-events               |   4 +
>>   3 files changed, 307 insertions(+), 14 deletions(-)
> Hi!
> 
> Should we pick something in there for the stable series
> (maybe the whole thing?)  Or is lsi53c895a hopeless? :)

Up to Helge, personally I wouldn't bother.



