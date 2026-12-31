Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137E9606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=BoVB6anU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj4aP-0007Cw-OK; Wed, 30 Dec 2026 20:04:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj4aK-0007Bx-To; Wed, 30 Dec 2026 20:04:05 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj4aH-0002CF-R3; Wed, 30 Dec 2026 20:04:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798679024; bh=Jb/poh50M3BI1Z5a167rKz9SD6dc9DiPRmp3eH12FpY=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=BoVB6anUDzWQJOKCyInr8qdywiYnV7XFzoS3jZZ9LIPM7sb6olWulZrcpcM/YjvqY
 iWy7W5b0vow6gD3Zq9kQ7iLJbcVSgfDbh9KmMJTPT4y+C+adUyVeHebTY/CZELfWkq
 m1gmIFCDRiciKLxA93er1ay1hD5EB6sBxHq517QeC0FX/Rs6/rwaM108AiRq2Huycg
 qZwPrCfubQw7D3Yd8MhXXIsgm3bzx41l4YiaV8VsFjIgMNbQcnme1IG463gJ18X+6E
 ILvqM97zaiAAQ/Fr2HVpMNUBOCM7esNJ91bfUYBFWS8MW6Zz3eZhViEI2rCK6So1IH
 JhdblO19KnAnQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E17901F8458;
 Thu, 31 Dec 2026 04:03:44 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id AA2DE482295;
 Thu, 31 Dec 2026 04:03:44 +0300 (MSK)
Message-ID: <558fa819-d0e8-4d7e-9f8a-95392b58e924@tls.msk.ru>
Date: Thu, 31 Dec 2026 04:03:44 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] ahci: Check Bus Master before starting DMA/FIS engines
From: Michael Tokarev <mjt@tls.msk.ru>
To: Abhisek Panda <abhisek.panda1@nutanix.com>, qemu-devel@nongnu.org,
 qemu-block@nongnu.org, den@openvz.org, jsnow@redhat.com,
 mark.caveayland@nutanix.com
Cc: andychiu <andychiu@synology.com>, "Michael S . Tsirkin" <mst@redhat.com>, 
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261103053422.615686-1-abhisek.panda1@nutanix.com>
 <6f2d9e65-37ba-4bd9-9a4b-a1d583bb0e37@tls.msk.ru>
Content-Language: en-US, ru-RU
In-Reply-To: <6f2d9e65-37ba-4bd9-9a4b-a1d583bb0e37@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.91.131.166; envelope-from=mjt@tls.msk.ru;
 helo=gate-dom.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 13:02, Michael Tokarev wrote:
> On 11/3/26 08:34, Abhisek Panda wrote:
>> When a Windows guest puts an idle SATA drive into standby, it disables
>> PCI bus mastering on the AHCI controller but fails to clear the port
>> engine bits in the port command register. During post-migration
>> handling, QEMU's ahci_state_post_load function checks only these port
>> engine bits to determine whether to start the engines and map the FIS
>> receive buffer and Command List buffer.
>>
>> Because PCI bus mastering is disabled, DMA access to guest memory is
>> blocked. The consequences of this allocation depend on the bounce
>> buffer budget introduced in commit 637b0aa139 ("softmmu: Support
>> concurrent bounce buffers"), where each PCI device receives a 4 KiB
>> bounce buffer limit:
>>
>> 1. Silent Guest Memory Corruption (Budget Not Exceeded):
>>     To start the engine, QEMU allocates 1024 bytes for the command list
>>     and 256 bytes for the FIS receive buffer (1280 bytes total). With
>>     one or two active drives, mapping requests succeed by allocating
>>     private, zero-filled bounce buffers, allowing migration to
>>     complete cleanly. However, when the guest later resumes the drive
>>     and stops the port engines, unmapping writes those buffers
>>     back to the guest memory regions referenced by PxCLB and PxFB
>>     with zeroes. This leads to silent guest memory corruption.
>>
>> 2. Migration Failure (Budget Exceeded):
>>     When enough ports are active the 4 KiB bounce buffer budget is
>>     exceeded. The mapping call fails (e.g., "bad FIS receive
>>     buffer address") and the destination QEMU aborts migration.
>>
>> To resolve this issue, skip port engine startup in
>> ahci_state_post_load() if PCI bus mastering is disabled. When Windows
>> 10 re-enables bus mastering to access the idle drive, traces
>> show that it explicitly restores the state: it sets the Bus Master bit,
>> rewrites PxCLB and PxFB, toggles PxCMD to restart the engine, and issues
>> a COMRESET. Windows 7 does not hit this path because it does not disable
>> bus mastering during standby.
>>
>> Reported-by: andychiu <andychiu@synology.com>
>> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
>> Suggested-by: John Snow <jsnow@redhat.com>
>> Link: https://lists.gnu.org/archive/html/qemu-devel/2019-09/msg01544.html
>> Signed-off-by: Abhisek Panda <abhisek.panda1@nutanix.com>
>> Tested-by: Denis V. Lunev <den@openvz.org>
>> Reviewed-by: Denis V. Lunev <den@openvz.org>
>> ---
>>   hw/ide/ahci.c         | 17 ++++++++++++++---
>>   hw/ide/ich.c          |  8 ++++++++
>>   include/hw/ide/ahci.h |  1 +
>>   3 files changed, 23 insertions(+), 3 deletions(-)
> 
> This feels like a qemu-stable material (for all currently active stable series).

There was no reply, but I've an additional question.

10.0.x series lacks commit v10.0.0-1264-g8ff9e1def0e
"pci: Cache the bus mastering status in the device", which added bus_master_enabled
field to the PCIDevice structure.  And this change uses bus_master_enabled.

Now, should I perhaps pick 8ff9e1def0e to 10.0.x, or drop this change from 10.0.x
series?

Thanks,

/mjt

