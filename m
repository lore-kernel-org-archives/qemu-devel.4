Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBA5606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bSjThmSt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxBo-0004pW-GY; Tue, 22 Dec 2026 05:33:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxBm-0004p2-1a; Tue, 22 Dec 2026 05:33:50 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxBj-0000eF-V3; Tue, 22 Dec 2026 05:33:49 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UnkP094761; Tue, 22 Dec 2026 10:33:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=SRKhUP
 wEPpkUmKGAlNsC2ZhC5/XlkufkNp8jHToFGtY=; b=bSjThmStiDQD0sDtsJ+lql
 myFmrqMwXWkAV1K8a9cgncDn69ipBd+479VpYhZs959yjc8xqo8mTf2+oEmZEGAi
 B0JjVB4/9wi0vNMdtm24VkSEbHnDdqihCgYZ0EdJ5ONeQOQRwXdTf+e0Vta0y3tB
 mxurBwRtCRRS+1h1QwpKXg2NyIIVbkCNwzTyVEF2AvHqLiOre0u5wDTpjSulhDK4
 Ujh/TTLAchvDLVCjk4xyjewTdb/dAHqScw2L64qQ/u225Bi9Gvfdr4yz0VMdaq12
 exzPQgWw5hwmkYpqUb12SOwuOeBZBBFPhTPYs+WLc2f0TFWJwIX4yrcFW9KWDaCg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkd9jc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:33:45 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JPmn3624119; Tue, 22 Dec 2026 10:33:45 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg05gx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:33:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMAXhs734144856
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 10:33:43 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1353658069;
 Tue, 22 Dec 2026 10:33:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AE33C58062;
 Tue, 22 Dec 2026 10:33:37 +0000 (GMT)
Received: from [9.124.210.80] (unknown [9.124.210.80])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 10:33:37 +0000 (GMT)
Message-ID: <87cc2b85-e6af-475e-a866-d69a10f8b94e@linux.ibm.com>
Date: Tue, 22 Dec 2026 16:03:36 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] ppc/spapr: Preserve VFIO MSI-X shadow and block
 BAR mmap on EEH reset
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org, 
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
 <20261215131248.80076-3-nnmlinux@linux.ibm.com>
 <e29549c7-024b-4e13-bab0-884dbbc529a5@redhat.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <e29549c7-024b-4e13-bab0-884dbbc529a5@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: RJ9vbbB9H3VvfOSF17ZJ-YemaZa9oB7W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX0bkpeewBWwpa
 dvRTyIQa9+N3zDh3vVSB/YMo5VOQnRk0HPf0SnIXQqad9GR37SqvySXS5/jJWEvxYIpoRp6i0JY
 8fq9QgC4pN1ZWi1YrKqwShVTyQ1ZxEE=
X-Proofpoint-ORIG-GUID: l8-8sWDkLduVQMswjtQVWP8Sv7fM1dkE
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a520a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=KRxCh9hopBN66ZKWz4AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfXyHKfJ92dRyxD
 ZW+5cqKVqOpQxfJUAruQNBk+6Zs803hkUYgQ8y/rZacHL2aUK2ICJ0lGlv3AqTzLp2EZnP02hfN
 1KQOB8OlMts2aovPF6e+/6pxhMV91mgO7lLWEfk87XfLXzkOeHKMQu2CWiqNdnb5Pvj0ntBSdbv
 R3jMaPBwnfDZkKDRUnx+BUqWgNZT/0ZSRNbeWAGixs09u15Ba2qvjOgsbCiCSKO2B9TLjYF5iv+
 5zh6buHyDFV/eFSZzwTotAEywhk2a5zSR/QWkALfUBrZStsZ64trHe7xmvm2v/MSmHfIn5xASPI
 +b+0l868NUk1CXpOgprqpHK0YFJFJ67Shl3+qMMkMvSdwnOynLYR8+eIGnLutK09BoIXz2uuwlY
 gju+ALT6Xx3bKKotPAYq570CD5OHenCaiI/LByPhB3AvvNLFfA6e62ZLrJwaSmQTfVhkqbK9w47
 KDlmfrqS7D/J6kp7A0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220025
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cédric,

On 21/12/26 3:25 PM, Cédric Le Goater wrote:
> On 12/15/26 14:12, Narayana Murty N wrote:
>> Prepare VFIO PCI devices before a pSeries EEH hot or fundamental PE
>> reset without destroying the MSI-X state that the guest needs to
>> recover interrupts.
>>
>> The existing path clears MSI-X Enable and then calls msix_reset(). On
>> pSeries with vfio-no-msix-emulation=true, QEMU keeps the MSI-X messages
>> used by ibm,change-msi in its software shadow. The Linux EEH recovery
>> sequence does not necessarily issue ibm,change-msi again. Clearing the
>> shadow with msix_reset() therefore loses the message address/data needed
>> when MSI-X is enabled again.
>>
>> Preserve the shadow by removing msix_reset(). Read the MSI-X Message
>> Control value from QEMU's cached PCI config space, clear only MSI-X
>> Enable, and write it through pci_host_config_write_common(). This keeps
>> the normal VFIO MSI-X disable/enable transition.
>>
>> Also block direct BAR mmap access before changing MSI-X state by calling
>> vfio_pci_mmap_block(). Testing with a VFIO-passed-through BCM5719
>> showed that restoring direct mmap after VFIO_EEH_PE_CONFIGURE can leave
>> the device inaccessible again during guest resume, while keeping BAR
>> access on the VFIO region read/write path allows EEH recovery to
>> complete and the device to remain functional. Release the existing BAR
>> mappings rather than retaining them in a disabled state. Blocking mmap
>> first also prevents subsequent interrupt-mode transitions from
>> re-enabling the mmap path through the normal INTx policy.
>>
>> The generic VFIO helper provides only the persistent mmap-block
>> mechanism; the decision to use it for EEH remains local to the sPAPR
>> recovery code. No post-configure mmap restore is added because the
>> current testing does not establish a safe mechanism for re-establishing
>> direct BAR mappings after the PE reset.
>>
>> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
>> ---
>>   hw/ppc/spapr_pci_vfio.c | 75 ++++++++++++++++++++++++++++-------------
>>   1 file changed, 51 insertions(+), 24 deletions(-)
>>
>> diff --git a/hw/ppc/spapr_pci_vfio.c b/hw/ppc/spapr_pci_vfio.c
>> index a748a0bf4c..c164a7a6ce 100644
>> --- a/hw/ppc/spapr_pci_vfio.c
>> +++ b/hw/ppc/spapr_pci_vfio.c
>> @@ -32,6 +32,8 @@
>>    * Interfaces for IBM EEH (Enhanced Error Handling)
>>    */
>>   #ifdef CONFIG_VFIO_PCI
>> +#include "hw/vfio/pci.h"
>> +
>>   static bool vfio_eeh_container_ok(VFIOLegacyContainer *container)
>>   {
>>       /*
>> @@ -233,47 +235,72 @@ int spapr_phb_vfio_eeh_get_state(SpaprPhbState 
>> *sphb, int *state)
>>       return RTAS_OUT_SUCCESS;
>>   }
>> -static void spapr_phb_vfio_eeh_clear_dev_msix(PCIBus *bus,
>> -                                              PCIDevice *pdev,
>> -                                              void *opaque)
>> +static void spapr_phb_vfio_eeh_prepare_dev(PCIBus *bus,
>> +                                           PCIDevice *pdev,
>> +                                           void *opaque)
>>   {
>> -    /* Check if the device is VFIO PCI device */
>> +    VFIOPCIDevice *vdev;
>> +    uint16_t flags;
>> +
>>       if (!object_dynamic_cast(OBJECT(pdev), "vfio-pci")) {
>>           return;
>>       }
>> +    vdev = VFIO_PCI_DEVICE(pdev);
>> +
>>       /*
>> -     * The MSIx table will be cleaned out by reset. We need
>> -     * disable it so that it can be reenabled properly. Also,
>> -     * the cached MSIx table should be cleared as it's not
>> -     * reflecting the contents in hardware.
>> +     * Direct BAR mmap access may not be reliable after an EEH PE reset.
>> +     * Block mmap before changing MSI-X state so any resulting interrupt
>> +     * mode transition cannot re-enable it, and keep BAR accesses on the
>> +     * VFIO pread()/pwrite() path after the reset.  This avoids 
>> restoring
>> +     * the direct mmap path at an unproven point in EEH recovery.
>>        */
> 
> 
>> -    if (msix_enabled(pdev)) {
>> -        uint16_t flags;
>> -
>> -        flags = pci_host_config_read_common(pdev,
>> -                                            pdev->msix_cap + 
>> PCI_MSIX_FLAGS,
>> -                                            pci_config_size(pdev), 2);
>> -        flags &= ~PCI_MSIX_FLAGS_ENABLE;
>> -        pci_host_config_write_common(pdev,
>> -                                     pdev->msix_cap + PCI_MSIX_FLAGS,
>> -                                     pci_config_size(pdev), flags, 2);
>> +    vfio_pci_mmap_block(vdev);
> 
> not useful. Just replace with :
> 
>      for (i = 0; i < PCI_ROM_SLOT; i++) {
>          vfio_region_unmap(&vdev->bars[i].region);
>      }
> 
Agreed. I'll use vfio_region_unmap() directly as suggested.
> 
>> +
>> +    if (!msix_enabled(pdev)) {
>> +        return;
>>       }
>> -    msix_reset(pdev);
> 
> ok. That's the fix to preserve the software shadow.
> 
I'll retain this change as is.

>> +    /*
>> +     * Disable MSI-X by clearing the Enable bit in the MSI-X Message
>> +     * Control register.  We use the cached config value to avoid a
>> +     * config-space read while the PE may still be frozen.
>> +     *
>> +     * Writing through pci_host_config_write_common() causes VFIO to:
>> +     *   - release the active MSI-X vector eventfds,
>> +     *   - remove the KVM irqchip routes,
>> +     *   - disable the VFIO MSIX_IRQ_INDEX,
>> +     * so that the subsequent MSI-X Enable write from the guest driver
>> +     * is seen as a clean disabled-to-enabled transition and all
>> +     * vectors are re-armed through vfio_msix_vector_do_use().
>> +     *> +     * Do NOT call msix_reset() here.  On pSeries, QEMU's 
>> MSI-X table
>> +     * is a software shadow populated by the ibm,change-msi RTAS call.
>> +     * The EEH recovery sequence does not necessarily re-issue
>> +     * ibm,change-msi, so the shadow contains the only copy of the
>> +     * message addresses and data that Linux EEH will restore.
>> +     * msix_reset() would zero those shadow entries, leaving
>> +     * vfio_msix_enable() with no vectors to pass to
>> +     * vfio_msix_vector_do_use() and the device would never recover
>> +     * interrupts.
>> +     */
>> +    flags = pci_get_word(pdev->config + pdev->msix_cap + 
>> PCI_MSIX_FLAGS);
>> +    flags &= ~PCI_MSIX_FLAGS_ENABLE;
>> +    pci_host_config_write_common(pdev,
>> +                                 pdev->msix_cap + PCI_MSIX_FLAGS,
>> +                                 pci_config_size(pdev), flags, 2);
>>   }
>> -static void spapr_phb_vfio_eeh_clear_bus_msix(PCIBus *bus, void *opaque)
>> +static void spapr_phb_vfio_eeh_prepare_bus(PCIBus *bus, void *opaque)
>>   {
>> -       pci_for_each_device_under_bus(bus, 
>> spapr_phb_vfio_eeh_clear_dev_msix,
>> -                                     NULL);
>> +    pci_for_each_device_under_bus(bus, 
>> spapr_phb_vfio_eeh_prepare_dev, NULL);
>>   }
>>   static void spapr_phb_vfio_eeh_pre_reset(SpaprPhbState *sphb)
>>   {
>> -       PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
>> +    PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
>> -       pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_clear_bus_msix, 
>> NULL);
>> +    pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_prepare_bus, NULL);
>>   }
> 
> The EEH walk covers the whole PHB, so healthy devices also lose the fast
> path permanently :/
> 
The existing sPAPR VFIO EEH implementation supports a single IOMMU
group (within the same PE) per vPHB. Since EEH isolation and recovery
operate at the PE level, all devices within that PE are affected.
Hence, the PHB-wide walk is consistent with the existing recovery
scope.

Recreating the mappings after successful PE configuration also
addresses the permanent loss of the fast path.

> Have you tried to call vfio_region_mmap() after a successful 
> ibm,configure-pe
> to restore the mappings ?
> 
Yes, this works. I tested two consecutive EEH recovery events with
BCM5719 on POWER10 pSeries. The mmap/unmap traces and info mtree -f
confirm that all three BAR mappings are restored successfully.

I also verified clean guest shutdown, device reassignment to a
second guest and successful EEH recovery in that guest.

NVMe EEH recovery on PowerNV was successful as well.

Thanks for the suggestion. I'll incorporate these changes and
post v5.

Thanks,
Narayana Murty.

> Thanks,
> 
> C.
> 
>>   int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, int option)
> 
> 


