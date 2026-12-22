Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C31606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T4TztYfr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2TY-0003m3-Ut; Tue, 22 Dec 2026 11:12:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xg2TW-0003kA-Cm; Tue, 22 Dec 2026 11:12:30 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xg2TU-0007RH-9K; Tue, 22 Dec 2026 11:12:30 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEUGN8728931; Tue, 22 Dec 2026 16:12:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=GFnuPz
 mRLeouYKpO+3GFc+mPAct2Tx9IuA+e/1oTChk=; b=T4TztYfr43/HEAkDen9BhC
 /J40A4yW+EinBxWlx5fdEQay6JE/8lwGRqkuC7WFJDkHvnOmm/BsVMy4hXyolBaz
 x0fg1pYrrr0ttE6OmUtyuk3g+5ytk7Z65yXvGoVt+OVVVHoqEPBkYwze7UYjmDAj
 +YB3ZDEWV4lXstMF6gK15m8ZODWtE73XuVAu56tmnNOPRcoagRAH79xXWbdaAUTH
 oWQsmJTRX/vixyAZ5Lnu/gA/kH1E7TkqIsXZBwLvuz7ruMUM75gvEmSbJ6HDHhOS
 iyw3ub1o/0mojaC3XvaaExRAXYx6G0ncg1qLR+KaAuAFHvwXOIB6NWJVpgrWVe8A
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkegfn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 16:12:25 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEMMmx2379838; Tue, 22 Dec 2026 16:12:25 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19gpnn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 16:12:25 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMGCNo415794870
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 16:12:24 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C2E2758059;
 Tue, 22 Dec 2026 16:12:23 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 355F658058;
 Tue, 22 Dec 2026 16:12:19 +0000 (GMT)
Received: from [9.124.210.80] (unknown [9.124.210.80])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 16:12:18 +0000 (GMT)
Message-ID: <bd28754e-f1e3-408d-a651-62d80df84b89@linux.ibm.com>
Date: Tue, 22 Dec 2026 21:42:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] ppc/spapr: Preserve VFIO MSI-X shadow and
 unmap/remap BARs across EEH reset
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org, 
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, sourabhjain@linux.ibm.com,
 adityag@linux.ibm.com, npiggin@gmail.com, harshpb@linux.ibm.com,
 alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261222111852.22209-1-nnmlinux@linux.ibm.com>
 <20261222111852.22209-3-nnmlinux@linux.ibm.com>
 <957b69eb-113b-49fc-b437-9acc90ecdcfc@redhat.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <957b69eb-113b-49fc-b437-9acc90ecdcfc@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: rxaOxBhdADNIfrSFRlVVQGysJYZudw68
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NyBTYWx0ZWRfX0SlVXCuQq/Kg
 6G812kgidz8bYb0Rfv9tZX3hTpUHH0q/Od/FuTG/Or3OTaXwbxU8+QReycPD7s8VqClqoUpZJCe
 ibvUcCApUQnBMNT7p/QOI42xyZiULbE=
X-Proofpoint-ORIG-GUID: ImnL8Udxk6Ujbe89Q-rYJMA8q21FP19y
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2aa16a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=caLlC8tRDvcCRIg1kfcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NyBTYWx0ZWRfX/wa0HiaaEAgX
 jgkqS39PuKkw3ecPHeiqTicYqvDymUMZ3quMEsGmFjRPXPn4XoUgsYywwo59H6rfCxuAMtC+97r
 mKmyXK2++ZZZUQRv+ikzRDpg+nKGoV4R9K0QA2wWbjyttgVzg2Fh7L4ZZ4p1YL5+Gb9yQwpR/TX
 kJ7mLp2yKJm/T/pX2iFX4PXBoM9BV4YsE/MFrWVbVXnhG+UhjjvfTxfM0ofDTfn9ogRN4NYjJWY
 O5ZGV4Vn6u/NbGi2jlmoq7N1hJ7gd1OLHJAf6ZwPSGboI8Joj80IVdlHtuN/UUVdTHGm1yw30nw
 FkEIrHKGY8+IIjIa3ezxvrQpw3QzWnPvqcLI4ijp4ix5IOcIxiil/xHZjKsekJwCCrka3uVPDlh
 2lERREIjWN0/agmoTTLTD9jnyR9BOI/PwU4PypqnuYGnCERVowirUCfd2fneZwBvLJ4pwEuVyyd
 4WOmfw4Gs/FjNIayxrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220047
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

On 22/12/26 9:08 PM, Cédric Le Goater wrote:
> On 12/22/26 12:18, Narayana Murty N wrote:
>> Prepare VFIO PCI devices before a pSeries EEH hot or fundamental PE
>> reset without destroying the MSI-X state that the guest needs to
>> recover interrupts.
>>
>> On pSeries with vfio-no-msix-emulation=true, QEMU maintains the MSI-X
>> messages used by ibm,change-msi in its software shadow. The Linux EEH
>> recovery sequence does not necessarily issue ibm,change-msi again.
>> Preserve the shadow by avoiding msix_reset(). Clear only MSI-X Enable in
>> Message Control using QEMU's cached config word and write it through
>> pci_host_config_write_common() to release the host irqfds cleanly.
>>
>> Before initiating the reset, release all direct mmap BAR subregions
>> using vfio_region_unmap() so that MMIO accesses during the reset window
>> fall back to the VFIO region read/write path.
>>
>> After a successful ibm,configure-pe RTAS call (VFIO_EEH_PE_CONFIGURE),
>> recreate direct BAR mmaps with vfio_region_mmap() for any unmapped
>> regions.
>>
>> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
>> ---
>>   hw/ppc/spapr_pci_vfio.c | 115 +++++++++++++++++++++++++++++++---------
>>   1 file changed, 91 insertions(+), 24 deletions(-)
>>
>> diff --git a/hw/ppc/spapr_pci_vfio.c b/hw/ppc/spapr_pci_vfio.c
>> index a748a0bf4c..9257be3c4b 100644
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
>> @@ -233,47 +235,74 @@ int spapr_phb_vfio_eeh_get_state(SpaprPhbState 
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
>> +    int i;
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
>> +     * Direct BAR mmap access is not reliable while the PE is in an 
>> error
>> +     * state or undergoing reset. Release the mmap-backed subregions 
>> before
>> +     * changing MSI-X state so that BAR accesses fall back to the VFIO
>> +     * region read/write path during the reset window.
>>        */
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
>> +    for (i = 0; i < PCI_ROM_SLOT; i++) {
>> +        vfio_region_unmap(&vdev->bars[i].region);
>>       }
>> -    msix_reset(pdev);
>> +    if (!msix_enabled(pdev)) {
>> +        return;
>> +    }
>> +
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
>> +     *
>> +     * Do NOT call msix_reset() here.  On pSeries, QEMU's MSI-X table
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
>>   int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, int option)
>> @@ -305,6 +334,42 @@ int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, 
>> int option)
>>       return RTAS_OUT_SUCCESS;
>>   }
>> +static void spapr_phb_vfio_eeh_post_configure_dev(PCIBus *bus,
>> +                                                  PCIDevice *pdev,
>> +                                                  void *opaque)
>> +{
>> +    VFIOPCIDevice *vdev;
>> +    int i;
>> +
>> +    if (!object_dynamic_cast(OBJECT(pdev), "vfio-pci")) {
>> +        return;
>> +    }
>> +
>> +    vdev = VFIO_PCI_DEVICE(pdev);
>> +
>> +    for (i = 0; i < PCI_ROM_SLOT; i++) {
>> +        VFIORegion *region = &vdev->bars[i].region;
>> +
>> +        if (region->nr_mmaps && !region->mmaps[0].mmap) {
>> +            vfio_region_mmap(region);
> 
> 
> I would check the returned error.
> 

Agreed. I'll follow the existing vfio_bar_register() error handling,
report the mmap failure and retain the VFIO region read/write fallback
without failing the PE configure operation.

Thanks,
Narayana

> C.
> 
> 
>> +        }
>> +    }
>> +}
>> +
>> +static void spapr_phb_vfio_eeh_post_configure_bus(PCIBus *bus, void 
>> *opaque)
>> +{
>> +    pci_for_each_device_under_bus(bus,
>> +                                  spapr_phb_vfio_eeh_post_configure_dev,
>> +                                  NULL);
>> +}
>> +
>> +static void spapr_phb_vfio_eeh_post_configure(SpaprPhbState *sphb)
>> +{
>> +    PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
>> +
>> +    pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_post_configure_bus, 
>> NULL);
>> +}
>> +
>>   int spapr_phb_vfio_eeh_configure(SpaprPhbState *sphb)
>>   {
>>       int ret;
>> @@ -314,6 +379,8 @@ int spapr_phb_vfio_eeh_configure(SpaprPhbState *sphb)
>>           return RTAS_OUT_PARAM_ERROR;
>>       }
>> +    spapr_phb_vfio_eeh_post_configure(sphb);
>> +
>>       return RTAS_OUT_SUCCESS;
>>   }
> 
> 


