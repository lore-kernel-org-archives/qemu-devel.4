Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A90606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=TdmmTRJb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj53k-0001jV-Qc; Wed, 30 Dec 2026 20:34:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj53a-0001it-GW; Wed, 30 Dec 2026 20:34:18 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj53X-0008QW-Op; Wed, 30 Dec 2026 20:34:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798680851; bh=gacCK7EZ3bBFuYHTYq36LfuR2iWPjVhTZTaSBoSM418=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=TdmmTRJbVCIm3UNi54RxfE1oHOPhWGLqfEaCP/4LBObDKTsxzaib7DjoSUpEs/Gsb
 yOYvOhFKj9lKKnQ5mDlKasj0d6olr0Q4m7vQ0CwiQQGh/c0dYaZBaYIhXaX+SV5xL6
 0PjYtgusJxxOqc5xBnfcZBhStiAtHvErrWBX+WgrORxxr7uWQm7v747HMq2/ZHTQjZ
 74P1HVh01PI1kg3BAGNlsRsIHZ592k1PKRNYq5yB9x4PZgTn3bGStM8UzmnIDEe3WJ
 dXi1XQEMFAEfgOVnN4ecdRjYh8UWgBR+01BEAelMqZTPX2xHXX6Fi5Ml6lDTcah4iC
 GmFmM/vFtpPJA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 46FDC1F8461;
 Thu, 31 Dec 2026 04:34:11 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 175384822B8;
 Thu, 31 Dec 2026 04:34:11 +0300 (MSK)
Message-ID: <4efb5566-adba-4170-82c9-f820ec21bc1c@tls.msk.ru>
Date: Thu, 31 Dec 2026 04:34:10 +0300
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
 <558fa819-d0e8-4d7e-9f8a-95392b58e924@tls.msk.ru>
Content-Language: en-US, ru-RU
In-Reply-To: <558fa819-d0e8-4d7e-9f8a-95392b58e924@tls.msk.ru>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 04:03, Michael Tokarev wrote:
...
> 10.0.x series lacks commit v10.0.0-1264-g8ff9e1def0e
> "pci: Cache the bus mastering status in the device", which added bus_master_enabled
> field to the PCIDevice structure.  And this change uses bus_master_enabled.
> 
> Now, should I perhaps pick 8ff9e1def0e to 10.0.x, or drop this change from 10.0.x
> series?

Or perhaps better yet, change:

static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
{
     AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);

     return PCI_DEVICE(d)->is_master;
}

to:

static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
{
     AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);

     return PCI_DEVICE(d)->bus_master_enable_region.enabled;
}

or maybe:

static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
{
     AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);
     PCIDevice *pci_dev = PCI_DEVICE(d);

     return (pci_get_word(pci_dev->config + PCI_COMMAND) &
             PCI_COMMAND_MASTER) && pci_dev->has_power;
}

or something similar, which works in 10.0.x?

Thanks,

/mjt

