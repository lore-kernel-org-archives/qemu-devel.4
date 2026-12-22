Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AC9606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gEPn4x2/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfx7t-0002XL-08; Tue, 22 Dec 2026 05:29:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfx7r-0002Wi-Lm; Tue, 22 Dec 2026 05:29:47 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfx7p-0001S3-Fg; Tue, 22 Dec 2026 05:29:47 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UT9t3011193; Tue, 22 Dec 2026 10:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=fIVsFV
 vimsoGbJoW6fEStghVWvmGSymQewa6Fo6SY1o=; b=gEPn4x2/W2nvn6y9dbvlxA
 RBf1PH0KDJgMqWZrNG2qfDWtBkEPqnFo3SBkqyd+/aq6N8TIajvT8fzP/hBziyW+
 /2k4ZFjMjN2pjiZAqbOTQHN4e/hwGilhM2J6+/0F41Yb7eudS+tJnuIrWSIS85uc
 XC7oPt/+2WgiYQCp/S/ef8iJCM+pyHXJ5xLr9Mq5jVBciUcziy2UON9xcEUOLR6Q
 Mp7cBK2ci6oPoqd/2MRFIdhC5QtNuYdkumQVxmbA0ZtQfBXUNp3U4gMn89XKKNWQ
 BJfZFagAyuN7777RoppJ1sGEyndZtNZ7Imkl3g05pc6IvHfzC1GRfZ0dXYxMcDZA
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sftkb4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:29:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JNYp545897; Tue, 22 Dec 2026 10:29:40 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xyg1v5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:29:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMATcBd26411670
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 10:29:38 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E244A5806B;
 Tue, 22 Dec 2026 10:29:37 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9595458063;
 Tue, 22 Dec 2026 10:29:32 +0000 (GMT)
Received: from [9.124.210.80] (unknown [9.124.210.80])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 10:29:32 +0000 (GMT)
Message-ID: <16b1a7e0-6f31-4ef1-a70d-bb25db8005de@linux.ibm.com>
Date: Tue, 22 Dec 2026 15:59:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] vfio/pci: Add persistent BAR mmap blocking helper
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org, 
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
 <20261215131248.80076-2-nnmlinux@linux.ibm.com>
 <09226a2a-31d2-47f6-a408-7df70a5c1430@redhat.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <09226a2a-31d2-47f6-a408-7df70a5c1430@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 7h3Kb9cCbo4HRDE2rpuKxvEuEIf-c8fU
X-Proofpoint-GUID: W90mnGSQ2E-uBKUU6HlUi4jMT1loQrRt
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a5115 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=ep10ibOlhRtqLfilkZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX4u4cqf1uNN0W
 z5DQRH6GA4NsDuIoah8OOmlP0IFXMtzGhmOzaF2COqgkMqGzo8r71J5OLsoD0u43B6BwnlAew92
 TUdNMAYffkIvhw4GXGg2c2YVag+vyfA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX6/xDQM8Q8rsL
 R+d0tXnjhNxL60ODSKRXcoqQdnbb5xTg9A+BVcRRY5KBupv+vUzVXQ7G/3NvjQoDEJXT5VdiYYo
 oSNyL0MtDjeBXlDNTBGZGl4dlR8K+JMN6AACdU5RdyL0IlpOTu2kTP1ydQwgpGqIn2pIzDhNZf0
 4tHtirvsesApcS58QdJhNMiF1bmI4elOKwpkGvi587ddCddqur8MKEenza6N+EOOrRSNtCNu45n
 948oCL7QX4R+PHrZSh0tmpHAu/pPvWJ+TO226wM7xGxBhmfaJsnF5JnDHCXpWVJAiwSaIBtC4ta
 hthLlCQDL9hE6ZF5elmlCZ1hqgvdB9u1squvWEhHnkKXCAKvTpXyc2tFWsn9rA8JClv4FLs7faq
 fN6KQoWknELjoeORH4f5TD+2OBdBK8tViqZT+9P99KVbSD1KH4E9zTVvbJWDr+sCKrN0UPKzSDG
 73InqZs1C9APvjZ+ClQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023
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

On 21/12/26 3:18 PM, Cédric Le Goater wrote:
> On 12/15/26 14:12, Narayana Murty N wrote:
>> Some platform recovery flows need to stop using direct mmap-backed BAR
>> subregions after a device reset. Disabling the subregions once is not
>> sufficient because the VFIO INTx mmap timer and interrupt-mode
>> transitions can later call vfio_mmap_set_enabled() to re-enable them.
>> Furthermore, merely disabling the subregions leaves the underlying
>> host mappings alive in QEMU's address space.
>>
>> Add a reusable vfio_region_unmap() helper to remove the mmap-backed
>> MemoryRegions and release the underlying host mappings of a VFIORegion.
>>
>> Add a generic per-device mmap_blocked state and vfio_pci_mmap_block().
>> Once a device is blocked, attempts to re-enable its direct BAR mmap
>> subregions are ignored. The helper also cancels any pending INTx mmap
>> re-enable timer and releases all currently mapped BAR subregions via
>> vfio_region_unmap().
>>
>> The parent VFIO MemoryRegion remains intact, allowing BAR accesses to
>> continue through vfio_region_read()/vfio_region_write() using
>> pread()/pwrite() on the VFIO device fd, subject to the device's access
>> state. The helper contains no platform-specific recovery policy;
>> callers decide when direct mmap access needs to remain blocked.
>>
>> The block is intentionally persistent for the lifetime of the VFIO
>> device object. No unblock operation is provided until a safe mechanism
>> for re-establishing direct BAR mappings following recovery has been
>> established.
>>
>> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
>> ---
>>   hw/vfio/pci.c         | 63 +++++++++++++++++++++++++++++++++++++++++++
>>   hw/vfio/pci.h         |  7 +++++
>>   hw/vfio/region.c      | 15 +++++++++++
>>   hw/vfio/vfio-region.h |  1 +
>>   4 files changed, 86 insertions(+)
>>
>> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
>> index cb7cc011fc..2c32f031bc 100644
>> --- a/hw/vfio/pci.c
>> +++ b/hw/vfio/pci.c
>> @@ -1949,11 +1949,74 @@ static void 
>> vfio_mmap_set_enabled(VFIOPCIDevice *vdev, bool enabled)
>>   {
>>       int i;
>> +    /*
>> +     * Some recovery flows require direct BAR mmap to remain disabled
>> +     * after a device reset.  Honour mmap_blocked so that INTx timer
>> +     * callbacks and interrupt-mode transitions cannot re-enable
>> +     * the direct mmap subregions once the device has been blocked.
>> +     */
>> +    if (vdev->mmap_blocked) {
>> +        return;
>> +    }
>> +
>>       for (i = 0; i < PCI_ROM_SLOT; i++) {
>>           vfio_region_mmaps_set_enabled(&vdev->bars[i].region, enabled);
>>       }
>>   }
>> +/**
>> + * vfio_pci_mmap_block - Persistently block direct BAR mmap access
>> + * @vdev: the VFIO PCI device
>> + *
>> + * Some recovery flows cannot safely resume direct BAR mmap access using
>> + * mappings that were established before the device was reset.  Once the
>> + * device is blocked, keep accesses on the VFIO region read/write path
>> + * rather than allowing later interrupt-mode or timer activity to 
>> restore
>> + * the direct mmap subregions.
>> + *
>> + * This helper:
>> + *   1. Sets mmap_blocked so that no subsequent interrupt-mode
>> + *      transition or INTx mmap timer callback can re-enable direct
>> + *      BAR mmap access.
>> + *   2. Cancels any pending INTx mmap re-enable timer.
>> + *   3. Unmaps all currently active BAR mmap subregions.
>> + *
>> + * The parent slow-path VFIO MemoryRegion remains enabled, so BAR
>> + * accesses continue via vfio_region_read()/vfio_region_write() which
>> + * use pread()/pwrite() on the VFIO device fd.  This is slower than
>> + * the direct mmap path but remains available while mmap is blocked.
>> + *
>> + * The flag is intentionally not cleared by this helper.  Blocking is
>> + * persistent for the lifetime of the VFIO device object unless a future
>> + * change introduces an explicit, proven-safe unblock operation.
>> + *
>> + * The function is idempotent.
>> + */
>> +void vfio_pci_mmap_block(VFIOPCIDevice *vdev)
>> +{
>> +    int i;
>> +
>> +    if (vdev->mmap_blocked) {
>> +        return;
>> +    }
>> +
>> +    vdev->mmap_blocked = true;
>> +
>> +    /*
>> +     * Cancel any pending INTx mmap re-enable timer.  Without this the
>> +     * timer could still fire and call vfio_mmap_set_enabled() with
>> +     * enabled=true.  That would be blocked by the flag above, but
>> +     * cancelling it avoids the unnecessary wakeup.
>> +     */
>> +    if (vdev->intx.mmap_timer) {
>> +        timer_del(vdev->intx.mmap_timer);
>> +    }
>> +
>> +    for (i = 0; i < PCI_ROM_SLOT; i++) {
>> +        vfio_region_unmap(&vdev->bars[i].region);
>> +    }
>> +}
>> +
>>   static void vfio_bar_prepare(VFIOPCIDevice *vdev, int nr)
>>   {
>>       VFIOBAR *bar = &vdev->bars[nr];
>> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
>> index 7ff52e9a52..d4c3c9eeae 100644
>> --- a/hw/vfio/pci.h
>> +++ b/hw/vfio/pci.h
>> @@ -187,6 +187,12 @@ struct VFIOPCIDevice {
>>       bool defer_kvm_irq_routing;
>>       bool clear_parent_atomics_on_exit;
>>       bool skip_vsc_check;
>> +    /*
>> +     * Block direct BAR mmap subregions for the lifetime of this
>> +     * VFIO device.  Calls that would re-enable mmap are ignored
>> +     * while this flag is set.
>> +     */
>> +    bool mmap_blocked;
>>       uint16_t vpasid_cap_offset;
>>       OnOffAuto ats;
>>       VFIODisplay *dpy;
>> @@ -243,6 +249,7 @@ bool vfio_populate_vga(VFIOPCIDevice *vdev, Error 
>> **errp);
>>   /* BARs */
>>   void vfio_pci_bars_exit(VFIOPCIDevice *vdev);
>>   void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev);
>> +void vfio_pci_mmap_block(VFIOPCIDevice *vdev);
>>   /* Capabilities */
>>   bool vfio_pci_add_capabilities(VFIOPCIDevice *vdev, Error **errp);
>> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
>> index 8de26f3d9b..3832984668 100644
>> --- a/hw/vfio/region.c
>> +++ b/hw/vfio/region.c
>> @@ -536,6 +536,21 @@ void vfio_region_finalize(VFIORegion *region)
>>       region->nr = 0;
>>   }
> 
> 
> The common VFIO changes are unnecessary.
> 
> vfio_region_mmap() is only called from realize and once the mappings are
> released, the effect is permanent for the device lifetime. No transition
> can resurrect the fast  path on its own.
> 
Agreed. The mmap_blocked state was needed in the earlier implementation
where the mappings were retained but disabled. With the mappings now
released, this additional state is no longer necessary.

> I'd prefer to avoid adding per-device state to common structures for a
> recovery policy specific to one platform, pseries.
> 
Agreed. I'll drop the mmap_blocked state, vfio_pci_mmap_block()
helper and the associated INTx handling changes.

> you can keep vfio_region_unmap() export below.
> 
Sure. I'll retain only the vfio_region_unmap() helper and its
declaration in v5, keeping the EEH recovery policy local to sPAPR.

Thanks for the review.

Thanks,
Narayana Murty.
> Thanks,
> 
> C.
> 
> 
>> +void vfio_region_unmap(VFIORegion *region)
>> +{
>> +    int i;
>> +
>> +    if (!region->mem) {
>> +        return;
>> +    }
>> +
>> +    for (i = 0; i < region->nr_mmaps; i++) {
>> +        if (region->mmaps[i].mmap) {
>> +            vfio_subregion_unmap(region, i);
>> +        }
>> +    }
>> +}
>> +
>>   void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled)
>>   {
>>       int i;
>> diff --git a/hw/vfio/vfio-region.h b/hw/vfio/vfio-region.h
>> index abcfbacfff..8705c41c68 100644
>> --- a/hw/vfio/vfio-region.h
>> +++ b/hw/vfio/vfio-region.h
>> @@ -42,6 +42,7 @@ uint64_t vfio_region_read(void *opaque,
>>   int vfio_region_setup(Object *obj, VFIODevice *vbasedev, VFIORegion 
>> *region,
>>                         int index, const char *name, Error **errp);
>>   int vfio_region_mmap(VFIORegion *region);
>> +void vfio_region_unmap(VFIORegion *region);
>>   void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled);
>>   void vfio_region_exit(VFIORegion *region);
>>   void vfio_region_finalize(VFIORegion *region);
> 
> 


