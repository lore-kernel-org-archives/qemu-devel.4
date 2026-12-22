Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959E7606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mFQgc/0w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxu0-0007br-Jz; Tue, 22 Dec 2026 06:19:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxtz-0007ba-IT; Tue, 22 Dec 2026 06:19:31 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxtw-0006kh-SA; Tue, 22 Dec 2026 06:19:31 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9ULwH2661850; Tue, 22 Dec 2026 11:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pp1; bh=KdrK46FP/c9fUcz6R6HO2sJsZnJa
 8HN1pDGwQqqQGMc=; b=mFQgc/0wH6HW63P9z4rqMayhJo36laEPNdgJYrn8/oRN
 OEcM2eUPvZzbNZWkv+C1WmqcObFXcjbwvvWNcCf2ICpk7krxOpNyOFoWfRDgqrie
 dloYvt3cAwMEx0Vz4gpowXAdgZV8FBSEJU/2ASsq+5j6fqvru5gBDozbBvvPzoUu
 MG3a5lxfVwcPYf5sPl2xITTFesPZpeypA1N9AENK7pBtsQNRWZoxGygHH9xywJnl
 v+LUjHVAXpJRphd/QB7VoHPDd235TxIl6BSIGt+eWVxseiPajU6HpK0okL/1fcaj
 O3J2YpmgWnu4WF0aU+f+BJXEEOS/tEDetNdQA1q5sQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm5re8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 11:19:25 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JOjb4005174; Tue, 22 Dec 2026 11:19:24 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgj3v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 11:19:24 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMBJNne1573386
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 11:19:23 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2EBB758061;
 Tue, 22 Dec 2026 11:19:23 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A73D558059;
 Tue, 22 Dec 2026 11:19:16 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.124.210.80])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 11:19:16 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, sbhat@linux.ibm.com,
 mahesh@linux.ibm.com, sourabhjain@linux.ibm.com, adityag@linux.ibm.com,
 npiggin@gmail.com, harshpb@linux.ibm.com, alex@shazbot.org, clg@redhat.com
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
Subject: [PATCH v5 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
Date: Tue, 22 Dec 2026 16:48:38 +0530
Message-ID: <20261222111852.22209-1-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=y
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX++3Sgnoum0bI
 FuRAjdC9oED8yvr+cz7K+wCSr0cG4+AM2GedOFngnramKTNFitec9PR6yQoefDNnvAf162dBfj2
 RFbUGdWL63FmWHbnUwHZaUks++bRzuc3cJfg4TrbnqY5ToJQHa5/DTZkx+LcIB8ZKtjSW3BwSWq
 i9w9WzOBoKZqD0y87wBhp0C2P1WVMsV+W7sFAFvYP4ZldexNa3Pxr71gCGFu3X452gG86latxLf
 yL2FqM+VkAvbdNa6xtD0+DHUDerISfv57QPavOOv2TQ8lqjtg+JCcqM+CHjwObRWVvR8WuDR1Ik
 t57pGZeB3W7kiV/U6ckZOx/TQ9Ge4m4zqDT7uzpIIfE6bg7sCYzSx//FRP27qKyyZGVdjSwi0Sn
 7AE0vPof6yfZGRQ1Dv8jZL3sIsMgsNUfsrm4LTmA+u/tND3c/KbjyFje68ZW3/2ntad/Moj8oeS
 iLK2rQ4PSI/lsqWthTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX5u68qqHonzKM
 whUzo5oGCt2ZBaJdcyRSPrVWMjkLMXVzLt3n7CyQuRMqjtPT5NufcXePDD5frSsrCtb/heeWV4O
 W/fcCvA1ZMwgud1kZf5albEpMPbqDKI=
X-Proofpoint-GUID: 2DGSrPMgF53QJ1J-FhZZ8ho6gJC-HfRs
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a5cbe cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=qf4gfuq51q0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=ID6ng7r3AAAA:8 a=Ikd4Dj_1AAAA:8 a=NEAV23lmAAAA:8 a=IA0wh2spAAAA:8
 a=VnNF1IyMAAAA:8 a=2T1torVIGFoHBvo2HvgA:9 a=3ZKOabzyN94A:10 a=k40Crp0UdiQA:10
 a=AkheI1RvQwOzcTXhi5f4:22
X-Proofpoint-ORIG-GUID: DUxbNnohJbaWBWUIFBkpB6dLhntq48Ah
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220027
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enhanced Error Handling (EEH) is an existing POWER platform feature
for detecting, isolating and recovering from PCI errors. EEH operates
at the Partitionable Endpoint (PE) level, where a PE represents an
isolation domain that may contain one or more PCI devices or functions.

Unlike PCIe AER, which provides standardized PCIe error reporting,
EEH provides platform-specific error isolation and recovery through
firmware interfaces, RTAS on pSeries and OPAL on PowerNV.

For VFIO passthrough devices in a pSeries guest, the guest EEH
subsystem drives recovery through RTAS (Run-Time Abstraction Services)
calls. QEMU implements these RTAS services and forwards the recovery
requests to the host through the existing VFIO EEH PE operations.
The guest device driver participates in recovery through the standard
PCI error recovery callbacks.

The Linux EEH documentation [1], PCI error recovery documentation [2]
and QEMU sPAPR documentation [3][4] provide further details.

This series addresses two issues in the existing sPAPR VFIO EEH
recovery path.

1. MSI-X shadow preservation:

On pSeries, QEMU maintains the MSI-X messages programmed through
the ibm,change-msi RTAS call in its software shadow.

The existing EEH pre-reset path calls msix_reset(), which clears
this state. Since the guest EEH recovery sequence does not necessarily
reissue ibm,change-msi, the MSI-X message address and data required
for interrupt restoration may be lost.

Preserve the MSI-X shadow by clearing only MSI-X Enable through the
normal PCI configuration-write path.

2. BAR mmap handling across PE reset and recovery:

For devices where the MSI-X table is excluded from direct mmap,
the BAR can be split into multiple mmap-backed subregions.

Direct BAR mmap access is not reliable while the PE is undergoing
EEH reset. Before initiating PE reset, release the active BAR mmap
subregions via vfio_region_unmap() so that accesses during the reset
window fall back to the VFIO region read/write path.

Following Cédric's review on v4, the generic VFIO changes have been
simplified: common per-device mmap_blocked state has been dropped in
favor of exporting only vfio_region_unmap(), which sPAPR calls
directly. Once the mappings are released, `region->mmaps[i].mmap`
becomes NULL, preventing interrupt-mode transitions from re-enabling
them unexpectedly.

After a successful ibm,configure-pe RTAS call (VFIO_EEH_PE_CONFIGURE),
recreate fresh direct BAR mappings via vfio_region_mmap() for any
unmapped regions to restore the fast MMIO path. If mapping fails,
the device safely continues using the VFIO region read/write fallback.

Relationship with generic VFIO PCI error recovery:

Shameer's proposed VFIO PCI error recovery framework [5][6] introduces
host-driven PCI error recovery and recovery state notification to
userspace.

The existing sPAPR EEH mechanism already provides platform-specific
error isolation and guest-driven recovery through VFIO EEH PE
operations and RTAS interfaces.

The subsequent RFC v3 [7] also excludes EEH-enabled configurations
because their recovery callbacks do not provide the locking guarantees
required by the proposed recovery implementation.

This series is therefore intended to fix MSI-X shadow and BAR mapping
handling within the existing sPAPR EEH recovery path, rather than
introduce another PCI error recovery mechanism.

Patch organization:

Patch 1 exports the reusable vfio_region_unmap() helper in generic VFIO.

Patch 2 uses vfio_region_unmap() in the sPAPR EEH pre-reset path,
preserves the MSI-X software shadow, and restores direct BAR mappings
via vfio_region_mmap() after successful PE configuration.

Testing:

The series was tested on both pSeries and PowerNV platforms with
VFIO-passed-through PCI devices in QEMU/KVM pSeries guests.

1. pSeries (POWER10)

   Host platform: pSeries LPAR
   Processor: POWER10 (architected)
   Guest platform: pSeries
   PCI device: Broadcom BCM5719 Ethernet controller
   Guest driver: tg3

Without the fixes, EEH recovery reports success for the passed-through
BCM5719 device, but the network interface fails to recover its link:

<snip>
    EEH: Beginning: 'resume'
    PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
    PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
    EEH: Finished:'resume'
    EEH: Recovery successful.
# ethtool enP1p0s1 | grep Link
        Link detected: no
</snip>

With the series applied, EEH recovery completes and the network
link is restored:

<snip>
    EEH: Beginning: 'resume'
    PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
    PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
    EEH: Finished:'resume'
    EEH: Recovery successful.
    tg3 0001:00:01.0 enP1p0s1: Link is up at 1000 Mbps, full duplex
    tg3 0001:00:01.0 enP1p0s1: Flow control is on for TX and on for RX
# ethtool enP1p0s1 | grep Link
        Link detected: yes
</snip>

2. PowerNV

   Host platform: PowerNV (POWER9)
   Guest platform: pSeries
   PCI device: VFIO-passed-through NVMe controller
   Guest driver: nvme

An EEH error was injected on the host for the passed-through NVMe
device. The error was detected and recovery completed successfully.
Following recovery, the guest was able to resume filesystem mount
operations and successfully unmount the filesystem.

These tests exercise EEH recovery on both pSeries and PowerNV host
platforms, covering Ethernet and NVMe passthrough devices.


References:

[1] Linux PCI Bus EEH Error Recovery
    https://docs.kernel.org/arch/powerpc/eeh-pci-error-recovery.html

[2] Linux PCI Error Recovery
    https://www.kernel.org/doc/html/v6.8/PCI/pci-error-recovery.html

[3] QEMU pSeries documentation
    https://www.qemu.org/docs/master/system/ppc/pseries.html

[4] QEMU sPAPR hypervisor calls and RTAS
    https://www.qemu.org/docs/master/specs/ppc-spapr-hcalls.html

[5] Shameer's VFIO PCI error recovery RFC v2
    https://lore.kernel.org/all/20260929173305.204856-1-skolothumtho@nvidia.com/

[6] Corresponding QEMU implementation
    https://github.com/shamiali2008/qemu-master/commits/private-master-vfio-aer-test-v2/

[7] RFC v3, patch 20/20: vfio/pci: Enable recovery for supported
    native PCIe endpoints
    https://lkml.rescloud.iu.edu/hypermail/linux/kernel/2611.1/15652.html

Related kernel EEH work:

[8] https://lore.kernel.org/all/20261123102237.95860-6-nnmlinux@linux.ibm.com/

[9] https://lore.kernel.org/all/20260901174110.45356-1-nnmlinux@linux.ibm.com/

---

Change log:

v4-v5:
https://lore.kernel.org/qemu-devel/20261215131248.80076-1-nnmlinux@linux.ibm.com/

- Drop the per-device mmap_blocked state and the generic
  vfio_pci_mmap_block() helper. (Cédric)
- Retain only the vfio_region_unmap() export. (Cédric)
- Unmap BAR regions directly from the sPAPR EEH pre-reset path.
  (Cédric)
- Recreate BAR mappings using vfio_region_mmap() after successful
  ibm,configure-pe instead of leaving them permanently unmapped.
  (Cédric)
- Retain the MSI-X shadow preservation unchanged.
- Update the subject and commit message of patch 2/2 to reflect
  the revised BAR mapping handling.
- Validate repeated BCM5719 EEH recovery, BAR mapping restoration,
  guest shutdown and device reassignment on pSeries, and NVMe EEH
  recovery on PowerNV.

v3-v4:
https://lore.kernel.org/qemu-devel/20261123081546.49210-4-nnmlinux@linux.ibm.com/

- Release the existing BAR mmap subregions instead of retaining them
  in a disabled state. (Cédric)
- Reuse vfio_subregion_unmap() through vfio_region_unmap().
- Retain the persistent mmap blocking policy and MSI-X shadow
  preservation from v3.
- Update the cover letter with EEH background, documentation references
  and the relationship with Shameer's proposed VFIO PCI error recovery
  framework. (Cédric)
- Include references to related kernel EEH patches and correct the
  revision history. (Cédric)

v2-v3:
https://lore.kernel.org/qemu-devel/20261027160258.48207-1-nnmlinux@linux.ibm.com/

- Replace the EEH-specific VFIO helpers with a generic
  vfio_pci_mmap_block() helper, keeping the EEH recovery policy
  local to sPAPR.
- Introduce per-device mmap_blocked state to prevent INTx timer
  and interrupt-mode transitions from re-enabling BAR mmap.
- Change BAR mmap handling from temporary disable/restore to
  persistent blocking based on BCM5719 passthrough testing.
- Remove the post-configure mmap restoration and associated
  sPAPR device/bus walkers.
- Separate the generic VFIO mechanism and sPAPR EEH policy into
  patches 1/2 and 2/2, respectively.
- Block BAR mmap before changing MSI-X state.
- Retain the MSI-X shadow preservation from v2.

v1-v2:
https://lore.kernel.org/qemu-devel/20260902114758.85160-1-nnmlinux@linux.ibm.com/

- Move BAR mmap and INTx mmap timer handling into VFIO PCI
  helpers. (Mahesh)
- Avoid direct access to VFIOPCIDevice BAR and INTx internals
  from spapr_pci_vfio.c. (Mahesh)
- Restore normal mmap handling after successful PE configuration.
- Keep BAR mmap disabled if VFIO_EEH_PE_CONFIGURE fails.
- Retain the MSI-X shadow preservation from v1.

Narayana Murty N (2):
  vfio: Export vfio_region_unmap() helper
  ppc/spapr: Preserve VFIO MSI-X shadow and unmap/remap BARs across EEH
    reset

 hw/ppc/spapr_pci_vfio.c | 115 +++++++++++++++++++++++++++++++---------
 hw/vfio/region.c        |  15 ++++++
 hw/vfio/vfio-region.h   |   1 +
 3 files changed, 107 insertions(+), 24 deletions(-)

-- 
2.54.0


