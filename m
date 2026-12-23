Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F8D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EQuAPDFF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ndgwoBs2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNvr-0003QQ-4M; Wed, 23 Dec 2026 10:07:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgNvp-0003QB-PY
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:07:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgNvj-0008OP-Nl
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:07:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798038422;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/BHf9569ilDufGkYIdTBPhXKKyUxDZ0u5MJ/bQedEJw=;
 b=EQuAPDFFpYUa0XQckOxKrtHrtiglx5vE3JTaEwV/LWMr1cGvkDiTFhBVGcB7K6+nj05vN3
 fbyl4+kLErnnB5tlIlquzo7wgtfisHFNHx5c2yzetqD6zLYejB0+vfluBVAPgUUNjk7bCj
 wAVg70LyIPqhyNoyeu4cOQJakjHCJvc=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-393-O8ajT_4SMDSY1q8H3Mnz5w-1; Wed, 23 Dec 2026 15:07:00 +0000
X-MC-Unique: O8ajT_4SMDSY1q8H3Mnz5w-1
X-Mimecast-MFC-AGG-ID: O8ajT_4SMDSY1q8H3Mnz5w_1798038419
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-560597c981eso18301621cf.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798038419; x=1798643219; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/BHf9569ilDufGkYIdTBPhXKKyUxDZ0u5MJ/bQedEJw=;
 b=ndgwoBs25S0lSMiJq0FIkNvjhczLyLFpsdrxIw4BoF5bWzqCwV6jiVHCYOzTJCvzc3
 Gka6bPWIkkcN0tIElpN2Ma4OlV/NNZ6p3dzDCpdxt4X9BAireTFBdId1xPnTBrivyB6o
 bhPEOD8Y75uQCnTcHrvVuEaab/tjjwUD2Ri4zYPNFBjJ2qdIrksnc8Hi36ePL9OxV0wJ
 cuBhWQRnIhMx2IG5RMFkTd+13NxHX8HNQhyxaRTo9Tdy7oQJIphbRdICXaw+iOIciJsx
 CWvUq/mQAry7oyK12IJWdIl21y49TGxYme/ApQrff2Sd3pD/ax5oSjZGzX5hoCkw2Agy
 5jFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038419; x=1798643219;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/BHf9569ilDufGkYIdTBPhXKKyUxDZ0u5MJ/bQedEJw=;
 b=MF/tFy7uw0EcwqW9D3gMXSWbZ/u1VfUYLDwY5jkEU+CsboD5i23EAkihVxMw6Ncwak
 fXjebooVFI0bhGZAAU0QDrqi+NlIFgh6d6iPAdByo0kaPNd7nZwCM6ko7zim9j3srbQl
 cpmIolwxpMJFAUNyb8rTtZ8RG3wnQQoA9u+HSRWzO3sUBvFIK1AuQyal3uUvdcAvhJMH
 6G8sn42XRwKfN9OuQMaWnfWcpTvONzxmblajDOUlr68cNxLmXnnd8guKq6QwCg/aLPWv
 lhr1PtMAsnG22/GoJfqof3dGdw2cca7nzXvuM6b1Kgl5mAGo4izDnd353MgBecJb3E1Q
 8qAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2GU+9NtcjuSnxaOelUHkto8IjDiSvBSt+SiqLO7kYSPNHv6jin4tQTXLgRKvfGTpi5V5dS13+cfjW@nongnu.org
X-Gm-Message-State: AB4q+uH6pt5SrY01Kh9L0CY/+wjcIM1CpPWZFjbpIMLzpCArJil1Lgqo
 WLjGbtFc3cUrVhpM50Ryjbb/RRXUXkuCWl/IiQ8oJ+/wYIVp80Q1HxPE9G96alfkq6q+9Q8OdMn
 ejc18bUKjNDWVEoCm8LIfFl/bJ+eQZw9m9HOKI3Mo8obQeJe/iv8E442D
X-Gm-Gg: AZFdTZdWPJrM717AoBYiPJ7dYB3Lt73R/KetoQAFRUl2P0sObNXzCoAELYZMP2mSsza
 8dXC2llL4Z+vrqgQrJnTKYH91S/gYFnyokFS3FOPEKI40sK3kI024jFiR0gTjF6lgve08jEj138
 o/NplsF2/7BwKVkPvh0aSvKDRNDn0BqCxahMTic/kaw4e7TZgHsdD+N0s5QrjEUk6K6Ryrb+Z4f
 t4D40sJ9JWq5JdtaqhCZVlwWPXrcG5RmJm9LZgyyyLNNbuJOtQhRYDNJeMwa2T4vsAyk8HxJFER
 t5n66IW2Ntj6XWODE9Nd/OY+HQepDPA11XG9H55xwzkgW1W2NFHKdfWZggXsm1uLSib9n3z5wvV
 lRMy2Y+Z62mWi1i/ZadnOpjvQcFHNX7tOUf6C3kZuMfqWVFcLwa0m/6E=
X-Received: by 2002:a05:622a:34f:b0:535:a5fa:ee05 with SMTP id
 d75a77b69052e-5608f4a1d8bmr100903111cf.69.1798038418937; 
 Wed, 23 Dec 2026 07:06:58 -0800 (PST)
X-Received: by 2002:a05:622a:34f:b0:535:a5fa:ee05 with SMTP id
 d75a77b69052e-5608f4a1d8bmr100901841cf.69.1798038418139; 
 Wed, 23 Dec 2026 07:06:58 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a42bb6csm118727481cf.0.2026.12.23.07.06.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:06:57 -0800 (PST)
Date: Wed, 23 Dec 2026 10:06:56 -0500
From: Peter Xu <peterx@redhat.com>
To: William Roche <william.roche@oracle.com>
Cc: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "david@redhat.com" <david@redhat.com>, Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@kaod.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@linaro.org>
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding I/O
Message-ID: <ayvjkMhuW9AK7lQ3@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261212215858.608765-1-william.roche@oracle.com>
 <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
 <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
 <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:10:08PM +0100, William Roche wrote:
> Thank you very much Duan and Philippe for looking at my description of the
> problem.
> 
> On 12/15/26 09:05, Duan, Zhenzhong wrote:
> > > From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> > > Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
> > > I/O
> > > 
> > > Hi William,
> > > 
> > > On 12/12/26 22:58, âWilliam Roche wrote:
> > > > From: William Roche <william.roche@oracle.com>
> > > > 
> > > > Hello,
> > > > 
> > > > I think I have identified a possible corruption bug on the VM reset
> > > > phase when the VM has a poisoned memory page, and I would like to have
> > > > your feedback about it:
> > > > 
> > > > When the VM memory is impacted by a hardware memory error, Qemu tracks
> > > > the poison locations, and is able to replace them with a clean memory
> > > > page on "VM reset". In other words, if the VM is rebooted, the
> > > > poisoned locations are replaced with new pages, calling
> > > > kvm_unpoison_all(), so that the VM can run with its full capacity
> > > > after the reboot.
> > > > 
> > > > The sequence is currently:
> > > >   main_loop_should_exit()
> > > >      pause_all_vcpus()
> > > >      qemu_system_reset(reason)
> > > >          pc_machine_reset()
> > > >              qemu_devices_reset(reason)
> > > >                  kvm_unpoison_all()
> > > >                      qemu_ram_remap() for each poison entry
> > > > 				[Discards/replaces the affected memory]
> > > >                  resettable_cold_reset_fn(sysbus)
> > > >                      device-tree reset traversal
> > > >                          virtio_pci_reset()
> > > >                              virtio_bus_reset()
> > > >                                  virtio_reset()
> > > >                                      virtio_set_status(vdev, 0)
> > > > 					[backend stop]
> > > > 
> > > > For vhost-scsi, that backend stop path is:
> > > >    vhost_scsi_set_status()
> > > >          vhost_scsi_stop()
> > > >              vhost_scsi_clear_endpoint()
> > > >                  VHOST_SCSI_CLEAR_ENDPOINT ioctl
> > > > 			[Kernel disconnects the endpoint
> > > > 			 and drains outstanding I/O]
> > > >              vhost_scsi_common_stop()
> > > >                  vhost_dev_stop()
> > > > 
> > > > For kernel vhost-net backed by TAP, it is:
> > > >    virtio_net_set_status()
> > > >          virtio_net_vhost_status()
> > > >              vhost_net_stop()
> > > >                  vhost_net_stop_one() for each queue pair
> > > >                      vhost_net_set_backend(fd = -1) for each queue
> > > >                          VHOST_NET_SET_BACKEND ioctl
> > > > 				[Kernel detaches and synchronizes
> > > > 				 backend I/O]
> > > >                      vhost_dev_stop()
> > > > 
> > > > As we can see, Qemu starts to pause all vcpus, so that the system is
> > > > "suspended" while we replace the memory.
> > > > But Some IO subsystems can continue to perform IOs even when the vCPUs
> > > > are suspended.
> > > > This would be the case for example with vhost_scsi and vhost_net or
> > > > VFIO.
> > > > 
> > > > But we can notice an ordering issue: the devices reset callback is
> > > > executed ater the kvm_unpoison_all() call.
> > > 
> > > I haven't looked at the patch, but this description reminded me a similar
> > > issue Eric fixed wrt reset ordering rules in general:
> > > https://lore.kernel.org/qemu-devel/20250218182737.76722-6-
> > > eric.auger@redhat.com/
> > > Committed as e39e3f8b8dea (with symptoms description). It seems a related
> > > precedent. Widening Cc list to developers involved with Eric series.
> > > 
> > > > A pending IO operation, referencing a memory area could still be
> > > > performed after the poisoned memory is fixed/replaced/remapped.
> > > > So imagine the case where this pending IO would take data from the
> > > > poisoned page location:
> > > > 	- Before the remapping, this IO would fail (the failure
> > > > 	  condition depends on the hardware/software stack used),
> > > > 	- but after the remapping, the IO could be reading data from the
> > > > 	  clean page replacing the poisoned one.
> > > > 	  Getting its data from a valid blank page,
> > > > 	  and leading to an IO corruption !
> > > 
> > > Note while looking at RAMBlockNotifier ("system/ramlist.h"), no callback
> > > for remap exist so we can not notify it... Can it be an issue with VFIO
> > > IOMMU after a reset/remap, CPU would use a new page but DMA still access
> > > the poisoned one?
> > 
> > I think this is not worse, at least we don't lead to IO corruption with
> > VFIO. But yes, we do stick with the poisoned page in VFIO.
> 
> 
> VFIO avoids the corruption on poisoned page, but the situation you describe
> looks a lot like a separate bug:
> If the backing page changes while that DMA mapping survives, CPU
> accesses can reach the replacement page while the device’s IOVA still
> targets the old page...
> In other words, after a memory error (that led to a VM crash, for example),
> the VFIO device memory access may be inconsistent after the reboot.   Isn't
> it ?

IIUC, unpoison falls into "uncoordinated discard" category (there's the
counter, ram_block_uncoordinated_discard_disabled_cnt).

Which means, I think we should check ram_block_discard_is_disabled() before
unpoison, and we need to skip if it's disabled.

> 
> 
> > > > Note that I haven't been able to create a test case showing a
> > > > corruption with this possible race condition.
> > > > 
> > > > 
> > > > The reset callback of a device stops, drains and reinitializes the
> > > > device.
> > > > 
> > > > So I'm suggesting to force a drain and flush of the block I/Os before
> > > > the page remapping only in the case where a poisoned page needs to be
> > > > replaced. And the reinitialization, loader and ROM restoration
> > > > continue to be performed after the memory replacement.
> > 
> > kvm_unpoison_all() is called in 'hold' phase, not clear if it's possible
> > to move outstanding DMA cancelling of those devices to 'enter' phase,
> > just like we moving vIOMMU reset to 'exit' phase. Not all devices need
> > to be moved, only those which can do DMA in parallel with reset.
> 
> As far as I understand it, a guest vIOMMU can change the situation, and a
> reset or subsequent guest reconfiguration could cause real DMA unmap and map
> operations for a memory range. A fresh map could pin the replacement
> backing, if the replacement has already been done.  But does it already work
> that way ?
> 
> I found the corruption problem with vhost_scsi and vhost_net where the VFIO
> DMA associated pinned page issue described above is not the same. Here the
> CPUs see the appropriate pages for both VM access from the vCPU and the
> virtio device. (So the inconsistency doesn't exist)
> 
> But the difficulty is still the same for VFIO and vhost_scsi or vhost_net:
> We have to drain and flush the pending I/Os, (quiece DMA, DMA mapping
> removal) before the memory replacement, and we have to reset the devices
> *after* the replacement, with their possible memory initialization, pining
> of the NEW memory, new mapping installation, and finally DMA is allowed
> again.
>  . A preparation step before the memory replacement,
>  . and a new initialization after the memory replacement.
> 
> 
> You are suggesting to create a DMA cancelling into the 'enter' phase, so I
> guess that this step would be a drain/flush/cancel of the pending I/Os, then
> a DMA quiece, DMA mapping removal before the current kvm_unpoison_all() call
> in 'hold' phase.
> 
> Unfortunately, QEMU has no single drain, flush, or cancel operation for an
> arbitrary set of devices.
> And I don't think that we have a new mapping installation step available in
> the code. So we would have to implement all the following new steps:
> 
>  1. drain/flush/cancel of the pending I/Os
>  2. DMA quiece, DMA mapping removal
>  3. new mapping installation, re-allowing DMA
> 
> 1 and 2 in 'enter' phase before kvm_unpoison_all() call in 'hold' phase.
> 3. after kvm_unpoison_all() call and before device reset in 'exit' phase.
> And all of this, only if a memory page had to be replaced.
> 
> Is it what needs to be done ?
> 
> I can see 3 possibilities to fix that:
> 
> A. maybe a simple method would be a adding a call to vm_stop() that will do
> the blk_drain and flush, transition all devices to STOP, at the beginning of
> the existing kvm_unpoison_all(), before the memory remapping (like I'm
> suggesting in the proposed commit).
> Of course there is still the unpin/unmap and remap steps that are needed:
> unpin/unmap between the vm_stop() and memory remapping, and DMA remapping
> right after the remap (still in the kvm_unpoison_all() function).
> 
> 
> B. On the other hand, a very quick (and inelegant) possibility is to *exit
> QEMU* in case of a memory remap is needed on VM reset (after an handled
> poisoning) *and*  VFIO or vhost is used.

Better not?  Quitting QEMU without admin quitting it sounds like the same
as QEMU crash, only if reset..

> 
> 
> C. Or do you prefer that a set of functions (different from the vm_stop()
> mechanism) is created of each missing steps ? Maybe a hook attached to each
> devices (so that it can take into account its specific possibilities).
> But this looks like a lot more work. Am I wrong on this ?
> 
> 
> Please let me know what direction I should adopt to fix both of these
> problems:
> 	- our possible I/O corruption for vhost virtio
> 	- our DMA unpin,unmap,remap needs for VFIO

According to reset.rst:

  DMA capable devices are expected to cancel all outstanding DMA operations
  during either 'enter' or 'hold' phases. IOMMUs are expected to reset
  during the 'exit' phase and this sequencing makes sure no outstanding DMA
  request will fault.

It looks to me we can do conditional unpoison in exit() phase, which means
when VFIO is there unpoison should be no-op and poisoned page will persist.

I'm not sure if there're other things that needs to order against the
unpoison, though, e.g. if something could use the new mapping, which need
to happen after unpoison.

Thanks,

> 
> Thanks in advance for your guidance.
> William.
> 
> 
> > > > The attached Patch forces a vm_stop before the memory remap, takes
> > > > note of it, and calls vm_prepare_start(false) to trigger the VM
> > > > state-change and prepare the VM to resume with resume_all_vcpus()
> > > > (only if vm_stop was used).
> > > > 
> > > > Could you please let me know what you think about this possible tiny
> > > > race condition and more importantly if my fixing approach is correct ?
> > > > 
> > > > If not, would you suggest another way to protect I/Os from poisoned
> > > > memory reset on reboot ?
> > > > 
> > > > Thanks in advance for your feedback.
> > > > William.
> > 
> 

-- 
Peter Xu

