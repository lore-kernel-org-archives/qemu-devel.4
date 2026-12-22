Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9EF606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YIpm0GAj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P0KDulr9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Wk-0003nG-SV; Tue, 22 Dec 2026 12:19:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xg3WP-0003iX-JY
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:19:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xg3WJ-0007Bw-KE
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:19:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797959964;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=7cP6ZK3dGydQ5fsTSKaBB1n6vPiMkCTEXEbT8ppD1Tg=;
 b=YIpm0GAjMy9DF2PvUNJtZU/z4azLpGSHAV1jRY8UNrWoZVwBlz6Dv+H7MRZytQN8O8JNUb
 bvM0BnsdAjQNXD6mtCvPSp9dov7qWkmxy3+85vN9xcGyOVIEP+aucuusldvPQOZKgs24ej
 iBYpuoFx1f6pJ0Ui5f+hYJ5scbzTDo8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554-p8tMJrHQONS3wgoN7jwy8A-1; Tue, 22 Dec 2026 17:19:21 +0000
X-MC-Unique: p8tMJrHQONS3wgoN7jwy8A-1
X-Mimecast-MFC-AGG-ID: p8tMJrHQONS3wgoN7jwy8A_1797959960
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a009f82bedso7877465e9.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797959960; x=1798564760; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7cP6ZK3dGydQ5fsTSKaBB1n6vPiMkCTEXEbT8ppD1Tg=;
 b=P0KDulr9lcEZh5y57nmbdJcPQ9zk++B08Yh1tpMWelJPntAJsDHoEzus/4jGfCKljb
 wzjBKzrtYYM4Ngj/ME/42k+0Ndxe86lHSn+x4AMp+WBaZbKYzBHvdUU9PcdwAy2PMTJA
 AvqO0NGB6qfxTnNVEWUFqRTEUIDwViUebX73KjSlTx9DdbT6wmBv+J/rr3w6mpy5EqEj
 k+05ZX+qjf3Ez6R86YMemcazGh0+pUfSm0a+8NsIYz0cWd1aZs8Lxjp2zhoFWUVQ4rkl
 PBc+kB66rRbd+l7g4TcJONTQOS5w6Dg667s3ihs2j1jfRHoQOlMGCGoAqHTnx7ajgBaP
 vsoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959960; x=1798564760;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7cP6ZK3dGydQ5fsTSKaBB1n6vPiMkCTEXEbT8ppD1Tg=;
 b=YZ1Hrp52OoH3aoCsBpGXoSJPSZlPKDCWclyYpJw4W4VAjjICX9gJjLNLkWN4VA0KaY
 wGpm2JLJDY+w2df3/mAtSGFmMzPUe7/i/z2JobzKSoIE4/BTz5rAfzWmeS0PsX5eci+Z
 d1ftsiU2dYeH+HD95JburB3rEj5LvVugnCqwILK5JR5oLvSRj6YX9yXsaOrNchEnxLSS
 0z1WnlFv2l7i/yW6DixhcLH0kohPYpUC9a92k2Q9ZPpSjl3Lfu9FwkmPX9mYF9qolAga
 24wv/yvN5lpOohxFQUw4/nOBlLCg8Kt1uHyJIMzct+7Do6IQQhFL9mAznnEAW10vcV2k
 viFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFN44bZM4ey6ARLpVsNz071YrDU82V9PV1zSVW3XyERSfABSftu6ygaTuIPIyZ2PY+1mjNCyfP9ok+i@nongnu.org
X-Gm-Message-State: AB4q+uFHyaW+HaMM8azzTVodYPLSUrx5Tr7qtvDVyd4tsI+uzt25Nnyo
 DEjf67DFyRhIE5DGTgUxVKljn7YaFEpDOBu2TMXIb3y97lRBesfoP6blO2aomyAMdEheath7FS7
 Sm7Ed++tLFcNCfgTbuZnV9sXAtDRZLHxKV0+hXAALsR3kpMD+WZVOdk6S
X-Gm-Gg: AZFdTZcCW3at3Kx7AcXw6QuW56wurLK2CUs69ZI+BrfbmS78Hd5IJow13R0wbxs2nEr
 9ZCmSIm1qFcXnxrPG87ZWe6ownapWgzReBYPyQOdOaidnDJuPNBXVkbX6lspeb6LON5ItI9Nub1
 dcjjH9Q+AbOXbnhsGxug/rODwojmV9rZCDgM6B7LnjtkXBygFkHRm+OnGMiiMJeka0sr/KkLg0H
 wTTzHzEPggUci+M3TkmuL40oSSDLBafFgVicb31YslydGMs7I4EELVWPuOK7GMZogmhfvhCqNZt
 HlMntZdg+1QrTs9M09ieuWqST7EJm3lBcBgxmsNdoFQ6MgSOhKpNBqrvOvcbwMu2zTqHmw5KsY+
 LG6jFlv3aIDNmgER7N6ZJpB1yS3Mo2DB6Ymn24qb0W2/1vm22hoAvqtSkVAnorvKoKWDZcYj6WD
 Kz9JEhYqFOy0jnn4iXz2vL/OYw8Q==
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id
 5b1f17b1804b1-4bdcf8e3bddmr48430575e9.29.1797959959695; 
 Tue, 22 Dec 2026 09:19:19 -0800 (PST)
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id
 5b1f17b1804b1-4bdcf8e3bddmr48430135e9.29.1797959959194; 
 Tue, 22 Dec 2026 09:19:19 -0800 (PST)
Received: from ?IPV6:2001:861:3f15:4310:2072:4859:bb20:939e?
 ([2001:861:3f15:4310:2072:4859:bb20:939e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f96d9sm389591845e9.8.2026.12.22.09.19.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 09:19:18 -0800 (PST)
Message-ID: <b67b2459-f090-41cf-a279-c82730bcec28@redhat.com>
Date: Tue, 22 Dec 2026 18:19:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, sourabhjain@linux.ibm.com,
 adityag@linux.ibm.com, npiggin@gmail.com, harshpb@linux.ibm.com,
 alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261222163717.30344-1-nnmlinux@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261222163717.30344-1-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URI_DOTEDU=1 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 17:37, Narayana Murty N wrote:
> Enhanced Error Handling (EEH) is an existing POWER platform feature
> for detecting, isolating and recovering from PCI errors. EEH operates
> at the Partitionable Endpoint (PE) level, where a PE represents an
> isolation domain that may contain one or more PCI devices or functions.
> 
> Unlike PCIe AER, which provides standardized PCIe error reporting,
> EEH provides platform-specific error isolation and recovery through
> firmware interfaces, RTAS on pSeries and OPAL on PowerNV.
> 
> For VFIO passthrough devices in a pSeries guest, the guest EEH
> subsystem drives recovery through RTAS (Run-Time Abstraction Services)
> calls. QEMU implements these RTAS services and forwards the recovery
> requests to the host through the existing VFIO EEH PE operations.
> The guest device driver participates in recovery through the standard
> PCI error recovery callbacks.
> 
> The Linux EEH documentation [1], PCI error recovery documentation [2]
> and QEMU sPAPR documentation [3][4] provide further details.
> 
> This series addresses two issues in the existing sPAPR VFIO EEH
> recovery path.
> 
> 1. MSI-X shadow preservation:
> 
> On pSeries, QEMU maintains the MSI-X messages programmed through
> the ibm,change-msi RTAS call in its software shadow.
> 
> The existing EEH pre-reset path calls msix_reset(), which clears
> this state. Since the guest EEH recovery sequence does not necessarily
> reissue ibm,change-msi, the MSI-X message address and data required
> for interrupt restoration may be lost.
> 
> Preserve the MSI-X shadow by clearing only MSI-X Enable through the
> normal PCI configuration-write path.
> 
> 2. BAR mmap handling across PE reset and recovery:
> 
> For devices where the MSI-X table is excluded from direct mmap,
> the BAR can be split into multiple mmap-backed subregions.
> 
> Direct BAR mmap access is not reliable while the PE is undergoing
> EEH reset. Before initiating PE reset, release the active BAR mmap
> subregions via vfio_region_unmap() so that accesses during the reset
> window fall back to the VFIO region read/write path.
> 
> Following Cédric's review on v4, the generic VFIO changes have been
> simplified: common per-device mmap_blocked state has been dropped in
> favor of exporting only vfio_region_unmap(), which sPAPR calls
> directly. Once the mappings are released, `region->mmaps[i].mmap`
> becomes NULL, preventing interrupt-mode transitions from re-enabling
> them unexpectedly.
> 
> After a successful ibm,configure-pe RTAS call (VFIO_EEH_PE_CONFIGURE),
> recreate fresh direct BAR mappings via vfio_region_mmap() for any
> unmapped regions to restore the fast MMIO path. If mapping fails,
> the device safely continues using the VFIO region read/write fallback.
> 
> Relationship with generic VFIO PCI error recovery:
> 
> Shameer's proposed VFIO PCI error recovery framework [5][6] introduces
> host-driven PCI error recovery and recovery state notification to
> userspace.
> 
> The existing sPAPR EEH mechanism already provides platform-specific
> error isolation and guest-driven recovery through VFIO EEH PE
> operations and RTAS interfaces.
> 
> The subsequent RFC v3 [7] also excludes EEH-enabled configurations
> because their recovery callbacks do not provide the locking guarantees
> required by the proposed recovery implementation.
> 
> This series is therefore intended to fix MSI-X shadow and BAR mapping
> handling within the existing sPAPR EEH recovery path, rather than
> introduce another PCI error recovery mechanism.
> 
> Patch organization:
> 
> Patch 1 exports the reusable vfio_region_unmap() helper in generic VFIO.
> 
> Patch 2 uses vfio_region_unmap() in the sPAPR EEH pre-reset path,
> preserves the MSI-X software shadow, and restores direct BAR mappings
> via vfio_region_mmap() after successful PE configuration.
> 
> Testing:
> 
> The series was tested on both pSeries and PowerNV platforms with
> VFIO-passed-through PCI devices in QEMU/KVM pSeries guests.
> 
> 1. pSeries (POWER10)
> 
>     Host platform: pSeries LPAR
>     Processor: POWER10 (architected)
>     Guest platform: pSeries
>     PCI device: Broadcom BCM5719 Ethernet controller
>     Guest driver: tg3
> 
> Without the fixes, EEH recovery reports success for the passed-through
> BCM5719 device, but the network interface fails to recover its link:
> 
> <snip>
>      EEH: Beginning: 'resume'
>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>      EEH: Finished:'resume'
>      EEH: Recovery successful.
> # ethtool enP1p0s1 | grep Link
>          Link detected: no
> </snip>
> 
> With the series applied, EEH recovery completes and the network
> link is restored:
> 
> <snip>
>      EEH: Beginning: 'resume'
>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>      EEH: Finished:'resume'
>      EEH: Recovery successful.
>      tg3 0001:00:01.0 enP1p0s1: Link is up at 1000 Mbps, full duplex
>      tg3 0001:00:01.0 enP1p0s1: Flow control is on for TX and on for RX
> # ethtool enP1p0s1 | grep Link
>          Link detected: yes
> </snip>
> 
> 2. PowerNV
> 
>     Host platform: PowerNV (POWER9)
>     Guest platform: pSeries
>     PCI device: VFIO-passed-through NVMe controller
>     Guest driver: nvme
> 
> An EEH error was injected on the host for the passed-through NVMe
> device. The error was detected and recovery completed successfully.
> Following recovery, the guest was able to resume filesystem mount
> operations and successfully unmount the filesystem.
> 
> These tests exercise EEH recovery on both pSeries and PowerNV host
> platforms, covering Ethernet and NVMe passthrough devices.
> 
> 
> References:
> 
> [1] Linux PCI Bus EEH Error Recovery
>      https://docs.kernel.org/arch/powerpc/eeh-pci-error-recovery.html
> 
> [2] Linux PCI Error Recovery
>      https://www.kernel.org/doc/html/v6.8/PCI/pci-error-recovery.html
> 
> [3] QEMU pSeries documentation
>      https://www.qemu.org/docs/master/system/ppc/pseries.html
> 
> [4] QEMU sPAPR hypervisor calls and RTAS
>      https://www.qemu.org/docs/master/specs/ppc-spapr-hcalls.html
> 
> [5] Shameer's VFIO PCI error recovery RFC v2
>      https://lore.kernel.org/all/20260929173305.204856-1-skolothumtho@nvidia.com/
> 
> [6] Corresponding QEMU implementation
>      https://github.com/shamiali2008/qemu-master/commits/private-master-vfio-aer-test-v2/
> 
> [7] RFC v3, patch 20/20: vfio/pci: Enable recovery for supported
>      native PCIe endpoints
>      https://lkml.rescloud.iu.edu/hypermail/linux/kernel/2611.1/15652.html
> 
> Related kernel EEH work:
> 
> [8] https://lore.kernel.org/all/20261123102237.95860-6-nnmlinux@linux.ibm.com/
> 
> [9] https://lore.kernel.org/all/20260901174110.45356-1-nnmlinux@linux.ibm.com/
> 
> ---
> 
> Change log:
> 
> v5-v6:
> https://lore.kernel.org/qemu-devel/20261222111852.22209-1-nnmlinux@linux.ibm.com/
> 
> - In patch 2/2,aded the check to return value of vfio_region_mmap()
>    during BAR mapping restoration and report failures. (Cédric)
> 
> v4-v5:
> https://lore.kernel.org/qemu-devel/20261215131248.80076-1-nnmlinux@linux.ibm.com/
> 
> - Drop the per-device mmap_blocked state and the generic
>    vfio_pci_mmap_block() helper. (Cédric)
> - Retain only the vfio_region_unmap() export. (Cédric)
> - Unmap BAR regions directly from the sPAPR EEH pre-reset path.
>    (Cédric)
> - Recreate BAR mappings using vfio_region_mmap() after successful
>    ibm,configure-pe instead of leaving them permanently unmapped.
>    (Cédric)
> - Retain the MSI-X shadow preservation unchanged.
> - Update the subject and commit message of patch 2/2 to reflect
>    the revised BAR mapping handling.
> - Validate repeated BCM5719 EEH recovery, BAR mapping restoration,
>    guest shutdown and device reassignment on pSeries, and NVMe EEH
>    recovery on PowerNV.
> 
> v3-v4:
> https://lore.kernel.org/qemu-devel/20261123081546.49210-4-nnmlinux@linux.ibm.com/
> 
> - Release the existing BAR mmap subregions instead of retaining them
>    in a disabled state. (Cédric)
> - Reuse vfio_subregion_unmap() through vfio_region_unmap().
> - Retain the persistent mmap blocking policy and MSI-X shadow
>    preservation from v3.
> - Update the cover letter with EEH background, documentation references
>    and the relationship with Shameer's proposed VFIO PCI error recovery
>    framework. (Cédric)
> - Include references to related kernel EEH patches and correct the
>    revision history. (Cédric)
> 
> v2-v3:
> https://lore.kernel.org/qemu-devel/20261027160258.48207-1-nnmlinux@linux.ibm.com/
> 
> - Replace the EEH-specific VFIO helpers with a generic
>    vfio_pci_mmap_block() helper, keeping the EEH recovery policy
>    local to sPAPR.
> - Introduce per-device mmap_blocked state to prevent INTx timer
>    and interrupt-mode transitions from re-enabling BAR mmap.
> - Change BAR mmap handling from temporary disable/restore to
>    persistent blocking based on BCM5719 passthrough testing.
> - Remove the post-configure mmap restoration and associated
>    sPAPR device/bus walkers.
> - Separate the generic VFIO mechanism and sPAPR EEH policy into
>    patches 1/2 and 2/2, respectively.
> - Block BAR mmap before changing MSI-X state.
> - Retain the MSI-X shadow preservation from v2.
> 
> v1-v2:
> https://lore.kernel.org/qemu-devel/20260902114758.85160-1-nnmlinux@linux.ibm.com/
> 
> - Move BAR mmap and INTx mmap timer handling into VFIO PCI
>    helpers. (Mahesh)
> - Avoid direct access to VFIOPCIDevice BAR and INTx internals
>    from spapr_pci_vfio.c. (Mahesh)
> - Restore normal mmap handling after successful PE configuration.
> - Keep BAR mmap disabled if VFIO_EEH_PE_CONFIGURE fails.
> - Retain the MSI-X shadow preservation from v1.
> 
> 
> *** SUBJECT HERE ***
> MIME-Version: 1.0
> Content-Type: text/plain; charset=UTF-8
> Content-Transfer-Encoding: 8bit
> 
> *** BLURB HERE ***
> 
> Narayana Murty N (2):
>    vfio: Export vfio_region_unmap() helper
>    ppc/spapr: Preserve VFIO MSI-X shadow and unmap/remap BARs across EEH
>      reset
> 
>   hw/ppc/spapr_pci_vfio.c | 119 ++++++++++++++++++++++++++++++++--------
>   hw/vfio/region.c        |  15 +++++
>   hw/vfio/vfio-region.h   |   1 +
>   3 files changed, 111 insertions(+), 24 deletions(-)

Applied to vfio-next.

Thanks,

C.


