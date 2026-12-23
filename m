Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70985606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=Vi8IoQki
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgR6m-0005NW-Hv; Wed, 23 Dec 2026 13:30:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xgR6J-0005Dk-Th
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:30:17 -0500
Received: from smtpout3.mo538.mail-out.ovh.net ([51.210.91.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xgR6F-0002MU-OK
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:30:11 -0500
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net [79.137.60.223])
 by mo538.mail-out.ovh.net (Postfix) with ESMTPS id 4jvgX31CrMz5xRg;
 Wed, 23 Dec 2026 18:29:55 +0000 (UTC)
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net. [127.0.0.1])
 by director3.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jasowangio@gmail.com>; Wed, 23 Dec 2026 18:29:55 +0000 (UTC)
Received: from mta7.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.37.33])
 by director3.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jvgX30NKsz1xpm;
 Wed, 23 Dec 2026 18:29:55 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.2])
 (Authenticated sender: clg@kaod.org)
 by mta7.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id A05BE203029; 
 Wed, 23 Dec 2026 18:29:54 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-97G002c569e03e-0332-4c68-85ba-92373bdfe9fe,
 E799F2A8222274F9EA6D889A47951EF3FED68D2A) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 128.79.244.134
Message-ID: <6cbd36fc-0d0a-42c2-b22d-eaede8876296@kaod.org>
Date: Wed, 23 Dec 2026 19:29:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding I/O
To: Peter Xu <peterx@redhat.com>, William Roche <william.roche@oracle.com>
Cc: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "david@redhat.com" <david@redhat.com>, Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@linaro.org>
References: <20261212215858.608765-1-william.roche@oracle.com>
 <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
 <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
 <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>
 <ayvjkMhuW9AK7lQ3@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <ayvjkMhuW9AK7lQ3@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 1378945912365886499
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGd3rwefNJNZwkHUzVm5fKYy2kHnhA9ufwAa82C3kwE1WbN8Omg2l1N1VX13oTG3r8Fbqgiq7WgguOFpOtU+cxGacgFuHKlb/wRIaL5QkpyhOpgkM6QTX2g0EvqGsPR0geYJ3L/rl2m7g//S2fkP7Tb9JSBKTAaJJ2VUDVl0wi92xXPx03IICBr8JmnD0OEHlmo/FZZmSX3LVyhfDvALIEeyc/+cTBqlqQzamHWU3Xz3FVB6QbTAyQgIDspZ+GU+9evxFf2NSXr3qrq6dOvrt4hpI6WY41IC9WSekvSpS7GLgdaOuu+8RZcTpB5ueeq+D2/dLJZX3605ahfv9/cM2JvmIEud+INdr7iXLlvRn3IzN+RP+QQAqwptozgnsm7uZOxCrNxV1CGnVMqD3UwuBusQSNqCIo3bw8BO92qnbB839vF9PnMEx5P3z/JwSvJjpjEgOXDxJAAZD+Ng8s9FChYXzJiYDeoNLy602G+DRdPWzNCYN1c0Cg23EVud7SJr7+khH7yx4DIN4uxtCY1j6XYY6+8yVaMFgvu8t6V7D/eQ0cpbEopnQ/J2Dene/mALqvhCDkluH7ic+iNHO2mrqzOVKJQp21N034qTk6xpQ+X3OGFDgqBhFN1CXUdsFkZ5Ni5e6hz6DtW1dgLKKC62e/1xmpsnO1xNThYlCrtafrDtg
DKIM-Signature: a=rsa-sha256; bh=1EQD3w96gnMWPlP+5uvN2zAF3xirehBX4KdId61YHGg=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1798050595; v=1;
 b=Vi8IoQki9YCQlVgqxhMt+nWuaWB6tZubpCDE3V1IlwQhkmjUCwug6/2gPwOkiu31/qRVBnMX
 mSh9bb/SBwJUmfFsu4d+94bp4uRB/utTujR5KjWN/b2Cy9f/ui2LNkfsDp+/sQxqkDTGILULgdU
 wCvheYZ2eyK8Zgz7B4+q8hWQGqVy6IaqlS+nFZXDm7vY/B3VfnXHCtjH+LLbevg2SYPf15/N5od
 SsIn+/gJxgS2PtpfSxJKJIYPaijuAqjKxYgRmU4YgrgzRMHKcZqNoJynHBlqy1igqLQVSGEkyLg
 oHOpyIltulniFjjTbBCGNQv7dxUC1nc5ipfAMk3yAgl4A==
Received-SPF: pass client-ip=51.210.91.32; envelope-from=clg@kaod.org;
 helo=smtpout3.mo538.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

On 12/23/26 16:06, Peter Xu wrote:
> On Tue, Dec 15, 2026 at 06:10:08PM +0100, William Roche wrote:
>> Thank you very much Duan and Philippe for looking at my description of the
>> problem.
>>
>> On 12/15/26 09:05, Duan, Zhenzhong wrote:
>>>> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>>> Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
>>>> I/O
>>>>
>>>> Hi William,
>>>>
>>>> On 12/12/26 22:58, âWilliam Roche wrote:
>>>>> From: William Roche <william.roche@oracle.com>
>>>>>
>>>>> Hello,
>>>>>
>>>>> I think I have identified a possible corruption bug on the VM reset
>>>>> phase when the VM has a poisoned memory page, and I would like to have
>>>>> your feedback about it:
>>>>>
>>>>> When the VM memory is impacted by a hardware memory error, Qemu tracks
>>>>> the poison locations, and is able to replace them with a clean memory
>>>>> page on "VM reset". In other words, if the VM is rebooted, the
>>>>> poisoned locations are replaced with new pages, calling
>>>>> kvm_unpoison_all(), so that the VM can run with its full capacity
>>>>> after the reboot.
>>>>>
>>>>> The sequence is currently:
>>>>>    main_loop_should_exit()
>>>>>       pause_all_vcpus()
>>>>>       qemu_system_reset(reason)
>>>>>           pc_machine_reset()
>>>>>               qemu_devices_reset(reason)
>>>>>                   kvm_unpoison_all()
>>>>>                       qemu_ram_remap() for each poison entry
>>>>> 				[Discards/replaces the affected memory]
>>>>>                   resettable_cold_reset_fn(sysbus)
>>>>>                       device-tree reset traversal
>>>>>                           virtio_pci_reset()
>>>>>                               virtio_bus_reset()
>>>>>                                   virtio_reset()
>>>>>                                       virtio_set_status(vdev, 0)
>>>>> 					[backend stop]
>>>>>
>>>>> For vhost-scsi, that backend stop path is:
>>>>>     vhost_scsi_set_status()
>>>>>           vhost_scsi_stop()
>>>>>               vhost_scsi_clear_endpoint()
>>>>>                   VHOST_SCSI_CLEAR_ENDPOINT ioctl
>>>>> 			[Kernel disconnects the endpoint
>>>>> 			 and drains outstanding I/O]
>>>>>               vhost_scsi_common_stop()
>>>>>                   vhost_dev_stop()
>>>>>
>>>>> For kernel vhost-net backed by TAP, it is:
>>>>>     virtio_net_set_status()
>>>>>           virtio_net_vhost_status()
>>>>>               vhost_net_stop()
>>>>>                   vhost_net_stop_one() for each queue pair
>>>>>                       vhost_net_set_backend(fd = -1) for each queue
>>>>>                           VHOST_NET_SET_BACKEND ioctl
>>>>> 				[Kernel detaches and synchronizes
>>>>> 				 backend I/O]
>>>>>                       vhost_dev_stop()
>>>>>
>>>>> As we can see, Qemu starts to pause all vcpus, so that the system is
>>>>> "suspended" while we replace the memory.
>>>>> But Some IO subsystems can continue to perform IOs even when the vCPUs
>>>>> are suspended.
>>>>> This would be the case for example with vhost_scsi and vhost_net or
>>>>> VFIO.
>>>>>
>>>>> But we can notice an ordering issue: the devices reset callback is
>>>>> executed ater the kvm_unpoison_all() call.
>>>>
>>>> I haven't looked at the patch, but this description reminded me a similar
>>>> issue Eric fixed wrt reset ordering rules in general:
>>>> https://lore.kernel.org/qemu-devel/20250218182737.76722-6-
>>>> eric.auger@redhat.com/
>>>> Committed as e39e3f8b8dea (with symptoms description). It seems a related
>>>> precedent. Widening Cc list to developers involved with Eric series.
>>>>
>>>>> A pending IO operation, referencing a memory area could still be
>>>>> performed after the poisoned memory is fixed/replaced/remapped.
>>>>> So imagine the case where this pending IO would take data from the
>>>>> poisoned page location:
>>>>> 	- Before the remapping, this IO would fail (the failure
>>>>> 	  condition depends on the hardware/software stack used),
>>>>> 	- but after the remapping, the IO could be reading data from the
>>>>> 	  clean page replacing the poisoned one.
>>>>> 	  Getting its data from a valid blank page,
>>>>> 	  and leading to an IO corruption !
>>>>
>>>> Note while looking at RAMBlockNotifier ("system/ramlist.h"), no callback
>>>> for remap exist so we can not notify it... Can it be an issue with VFIO
>>>> IOMMU after a reset/remap, CPU would use a new page but DMA still access
>>>> the poisoned one?
>>>
>>> I think this is not worse, at least we don't lead to IO corruption with
>>> VFIO. But yes, we do stick with the poisoned page in VFIO.
>>
>>
>> VFIO avoids the corruption on poisoned page, but the situation you describe
>> looks a lot like a separate bug:
>> If the backing page changes while that DMA mapping survives, CPU
>> accesses can reach the replacement page while the device’s IOVA still
>> targets the old page...
>> In other words, after a memory error (that led to a VM crash, for example),
>> the VFIO device memory access may be inconsistent after the reboot.   Isn't
>> it ?
> 
> IIUC, unpoison falls into "uncoordinated discard" category (there's the
> counter, ram_block_uncoordinated_discard_disabled_cnt).
> 
> Which means, I think we should check ram_block_discard_is_disabled() before
> unpoison, and we need to skip if it's disabled.
> 
>>
>>
>>>>> Note that I haven't been able to create a test case showing a
>>>>> corruption with this possible race condition.
>>>>>
>>>>>
>>>>> The reset callback of a device stops, drains and reinitializes the
>>>>> device.
>>>>>
>>>>> So I'm suggesting to force a drain and flush of the block I/Os before
>>>>> the page remapping only in the case where a poisoned page needs to be
>>>>> replaced. And the reinitialization, loader and ROM restoration
>>>>> continue to be performed after the memory replacement.
>>>
>>> kvm_unpoison_all() is called in 'hold' phase, not clear if it's possible
>>> to move outstanding DMA cancelling of those devices to 'enter' phase,
>>> just like we moving vIOMMU reset to 'exit' phase. Not all devices need
>>> to be moved, only those which can do DMA in parallel with reset.
>>
>> As far as I understand it, a guest vIOMMU can change the situation, and a
>> reset or subsequent guest reconfiguration could cause real DMA unmap and map
>> operations for a memory range. A fresh map could pin the replacement
>> backing, if the replacement has already been done.  But does it already work
>> that way ?
>>
>> I found the corruption problem with vhost_scsi and vhost_net where the VFIO
>> DMA associated pinned page issue described above is not the same. Here the
>> CPUs see the appropriate pages for both VM access from the vCPU and the
>> virtio device. (So the inconsistency doesn't exist)
>>
>> But the difficulty is still the same for VFIO and vhost_scsi or vhost_net:
>> We have to drain and flush the pending I/Os, (quiece DMA, DMA mapping
>> removal) before the memory replacement, and we have to reset the devices
>> *after* the replacement, with their possible memory initialization, pining
>> of the NEW memory, new mapping installation, and finally DMA is allowed
>> again.
>>   . A preparation step before the memory replacement,
>>   . and a new initialization after the memory replacement.
>>
>>
>> You are suggesting to create a DMA cancelling into the 'enter' phase, so I
>> guess that this step would be a drain/flush/cancel of the pending I/Os, then
>> a DMA quiece, DMA mapping removal before the current kvm_unpoison_all() call
>> in 'hold' phase.
>>
>> Unfortunately, QEMU has no single drain, flush, or cancel operation for an
>> arbitrary set of devices.
>> And I don't think that we have a new mapping installation step available in
>> the code. So we would have to implement all the following new steps:
>>
>>   1. drain/flush/cancel of the pending I/Os
>>   2. DMA quiece, DMA mapping removal
>>   3. new mapping installation, re-allowing DMA
>>
>> 1 and 2 in 'enter' phase before kvm_unpoison_all() call in 'hold' phase.
>> 3. after kvm_unpoison_all() call and before device reset in 'exit' phase.
>> And all of this, only if a memory page had to be replaced.
>>
>> Is it what needs to be done ?
>>
>> I can see 3 possibilities to fix that:
>>
>> A. maybe a simple method would be a adding a call to vm_stop() that will do
>> the blk_drain and flush, transition all devices to STOP, at the beginning of
>> the existing kvm_unpoison_all(), before the memory remapping (like I'm
>> suggesting in the proposed commit).
>> Of course there is still the unpin/unmap and remap steps that are needed:
>> unpin/unmap between the vm_stop() and memory remapping, and DMA remapping
>> right after the remap (still in the kvm_unpoison_all() function).
>>
>>
>> B. On the other hand, a very quick (and inelegant) possibility is to *exit
>> QEMU* in case of a memory remap is needed on VM reset (after an handled
>> poisoning) *and*  VFIO or vhost is used.
> 
> Better not?  Quitting QEMU without admin quitting it sounds like the same
> as QEMU crash, only if reset..
> 
>>
>>
>> C. Or do you prefer that a set of functions (different from the vm_stop()
>> mechanism) is created of each missing steps ? Maybe a hook attached to each
>> devices (so that it can take into account its specific possibilities).
>> But this looks like a lot more work. Am I wrong on this ?
>>
>>
>> Please let me know what direction I should adopt to fix both of these
>> problems:
>> 	- our possible I/O corruption for vhost virtio
>> 	- our DMA unpin,unmap,remap needs for VFIO
> 
> According to reset.rst:
> 
>    DMA capable devices are expected to cancel all outstanding DMA operations
>    during either 'enter' or 'hold' phases. IOMMUs are expected to reset
>    during the 'exit' phase and this sequencing makes sure no outstanding DMA
>    request will fault.
> 
> It looks to me we can do conditional unpoison in exit() phase, which means
> when VFIO is there unpoison should be no-op and poisoned page will persist.
> 
> I'm not sure if there're other things that needs to order against the
> unpoison, though, e.g. if something could use the new mapping, which need
> to happen after unpoison.
> 

So we need to walk each VFIO container's sections and do a
unmap/remap at the right time.

CPR already has a mechanism that reinstalls VFIO DMA mappings
without a topology change : vfio_region_remap() calling then
vfio_container_region_add(remap=true). Could we generalize it
and call if from an exit phase reset handler ?

C.




