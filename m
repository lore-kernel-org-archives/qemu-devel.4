Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6E1606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ef63w58n;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MrNQAcYx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjBCM-00052G-Pp; Thu, 31 Dec 2026 03:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xjBCG-00051X-Ng
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 03:07:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xjBCE-00046k-Sb
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 03:07:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798704457;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=melYou6Ls8SzL8JvwoeBg5RxxRPOFkUvPuPkAL76swA=;
 b=Ef63w58nhGJikgawmsKlfNKWS6sBwMRBWwBRDm9xkFsdSlaUS7TLpWKKgpTLzCLSJiYlhb
 PAkyPCCOebSCxKwPk3B4zaFGo0uaic5lrS1cwDmnqHZKEoLGKW2JqdDqAf5jKR9Bzyh1Y3
 TDCxKlEghg/yqbBanH2dx2EPIJIMSA8=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-325-tywaixLGM3622rz1G-zDaA-1; Thu, 31 Dec 2026 08:07:35 +0000
X-MC-Unique: tywaixLGM3622rz1G-zDaA-1
X-Mimecast-MFC-AGG-ID: tywaixLGM3622rz1G-zDaA_1798704454
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bdb750b41cso58270375e9.2
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 00:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798704454; x=1799309254; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=melYou6Ls8SzL8JvwoeBg5RxxRPOFkUvPuPkAL76swA=;
 b=MrNQAcYx/7pvYcsSTX8UBVN9XBliwPwtqxTqFID4Z0WF7YK1dJS1oi2QYH9zyhABl2
 qpJwBe/VW3yRUybtFqHcwU3bchnIxgWnRI8wvuzVvgO+APj/igd5JPYWg4zZyHZspVa3
 4nhXOq584QxlEFYW3shdjQzsUyK4D3kIQi3VFVw9c8LJJHuMGfBxwa1qFTjzgw0Ip6dY
 w53ggNQOT3TIn28z+T4KLz13+pyGH5qV0DCavZVym6NPYT6dHo+ZqpeuEfwI0Gyn+fuU
 vkPG4SDrEfIfXGULaM4EfVOEpQl5lzqvNGbqt+46mXdnK87gR/5D7FhnlVIjQXeEYSU/
 Vf5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704454; x=1799309254;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=melYou6Ls8SzL8JvwoeBg5RxxRPOFkUvPuPkAL76swA=;
 b=opNsW1Gw9pGhiSjaJE1cF+lVVdj8qTkF2U+fxVWBUlL4MomRA2yx/gS3J1zzxtuuGy
 vJVhLcblS17gRBivMpmItsQ4YKAzOokVHNAoK7xgD/P4PKXTeD4JkVsJq3pKw6a1I29X
 5NYGOdfK7KQDyPdebYvFFyhgmc/hyeYv1zkzk8RTUgi2pl81jX7Hml8gJc3f34l3cKaZ
 aXoSgFBtPg78AQRT6op0FE9cJJ/5PwkK19nm1YBaPybeWxRKEyjz5v911wehoVkL6A4c
 dD6q91fjAgKvJ22jlHYgskZm1KiIE0YBR03r9hMx2fPAy1hfAUrek91GwYvltKMvnNGU
 RZMA==
X-Forwarded-Encrypted: i=1;
 AL+hErFAu/baImLS2O1mkwBdN8J8J/WarKVMCJtdxrYsQ9i88KVp6BymdxybEb1ZZVjBGk2nxBb/JfPI64VR@nongnu.org
X-Gm-Message-State: AB4q+uHmnpS3TJTYp5j7US9eiWMgJAb3Q2l2m1gVHBAn9vrxItORhwqY
 AeCygLnRA+cgMG4JR2HJKRg3RB7PMtoKePPMg5qP5QGEdeiBmAkL/QEsz8Yli61qFJFPBe7a3V3
 RP7B+CZqtofV1hGFQBsvxqQi4RNH/dRYgK9qpc3XpcEw01PHHvq7dcuch
X-Gm-Gg: AZFdTZfG+2UsRdk6ZHJpfsP2orD+oPAfiAGNZmWyg/oDPUAsWFARNQf6+uuzLKbHIeu
 jsy6y4K3+3V/VKRStLZiH8V8xg+aGVxeJRg0ry538C4QY+ua5IUCpDMaoKRW/UWEoEByC9XSQtK
 hOvGVmF4oFtZ1WyicLlz1xFw7KutzhUezlP3oR7Sf2bZ8scpRxcX2diN7KlUqDI8NZ1lKTXd3id
 MaNoz0Tqk0zSZTQPReRIqxeiA2Y91ZqJCNdXFdO3oaBQLyE4bbrV3Tre/Fm2KJ+xhqKU1Lcd5AJ
 BEZo8le6/RnRVo+xC/dn+NB/nutPqVhQN1OWL0esqoQfe2df+I64nM8kUp8I0+grEL9uVXbOII8
 EJhtFzRwlYXLPTncCGh8ruTzGSza8NH3cYci6Ee4PtSixoi1r8jzT
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id
 5b1f17b1804b1-4bdcf8b091emr461646555e9.24.1798704453873; 
 Thu, 31 Dec 2026 00:07:33 -0800 (PST)
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id
 5b1f17b1804b1-4bdcf8b091emr461645725e9.24.1798704453319; 
 Thu, 31 Dec 2026 00:07:33 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm762229005e9.7.2026.12.31.00.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:07:32 -0800 (PST)
Date: Thu, 31 Dec 2026 03:07:29 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Abhisek Panda <abhisek.panda1@nutanix.com>, qemu-devel@nongnu.org,
 qemu-block@nongnu.org, den@openvz.org, jsnow@redhat.com,
 mark.caveayland@nutanix.com, andychiu <andychiu@synology.com>,
 QEMU Stable <qemu-stable@nongnu.org>
Subject: Re: [PATCH v3] ahci: Check Bus Master before starting DMA/FIS engines
Message-ID: <20261231030626-mutt-send-email-mst@kernel.org>
References: <20261103053422.615686-1-abhisek.panda1@nutanix.com>
 <6f2d9e65-37ba-4bd9-9a4b-a1d583bb0e37@tls.msk.ru>
 <558fa819-d0e8-4d7e-9f8a-95392b58e924@tls.msk.ru>
 <4efb5566-adba-4170-82c9-f820ec21bc1c@tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4efb5566-adba-4170-82c9-f820ec21bc1c@tls.msk.ru>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 04:34:10AM +0300, Michael Tokarev wrote:
> On 12/31/26 04:03, Michael Tokarev wrote:
> ...
> > 10.0.x series lacks commit v10.0.0-1264-g8ff9e1def0e
> > "pci: Cache the bus mastering status in the device", which added bus_master_enabled
> > field to the PCIDevice structure.  And this change uses bus_master_enabled.
> > 
> > Now, should I perhaps pick 8ff9e1def0e to 10.0.x, or drop this change from 10.0.x
> > series?

8ff9e1def0e is trivial so I would say if you have a dependency just
pick it.

> Or perhaps better yet, change:
> 
> static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
> {
>     AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);
> 
>     return PCI_DEVICE(d)->is_master;
> }
> 
> to:
> 
> static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
> {
>     AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);
> 
>     return PCI_DEVICE(d)->bus_master_enable_region.enabled;
> }
> 
> or maybe:
> 
> static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
> {
>     AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);
>     PCIDevice *pci_dev = PCI_DEVICE(d);
> 
>     return (pci_get_word(pci_dev->config + PCI_COMMAND) &
>             PCI_COMMAND_MASTER) && pci_dev->has_power;
> }
> 
> or something similar, which works in 10.0.x?
> 
> Thanks,
> 
> /mjt

