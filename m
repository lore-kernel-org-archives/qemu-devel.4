Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC456606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T4M5ghC9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C3ZBHy8b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg0GR-0006In-GK; Tue, 22 Dec 2026 08:50:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg0GO-0006IO-Ht
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 08:50:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg0GM-0008It-7R
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 08:50:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797947443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pTBtUo3h0klPHxm8kzZNuwDmTo4bBnhDWHoIAOuMoYE=;
 b=T4M5ghC96R2UV1V6ndZcHwD9V4WxfkQb12kHDBYwpkLGSDWCkQk/pU2MVkCv6swNvvUtKD
 P+L7o8lPltr+b8xGXn6/jZedUjWPk9vQva4VW2NB9OSvn/dcnHtmoJecjqZLvKDL6MInyF
 4zchgRwvcGIwfHCeAS/UitMbevNmkRM=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-173-LQ_0wGe0NdKFQV_zGBTLpA-1; Tue, 22 Dec 2026 13:50:41 +0000
X-MC-Unique: LQ_0wGe0NdKFQV_zGBTLpA-1
X-Mimecast-MFC-AGG-ID: LQ_0wGe0NdKFQV_zGBTLpA_1797947441
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9541f7a9888so112373685a.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797947441; x=1798552241; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pTBtUo3h0klPHxm8kzZNuwDmTo4bBnhDWHoIAOuMoYE=;
 b=C3ZBHy8bQUtyL1A6zlXzZO/O0h0cQAbbNbpGGFXj8Ub+moQFYlf7soAB6YRk9DZA0j
 mV2Hs2/sYIEMnQqyEp30u3dJ4WaDrMwAqVIO3bMU5DaOSHA2JxdAnEl4EXiSpv0mcrI6
 PhGuLFXMoeHAYNeDbcMrb/2XmedirvW6zrUtGwMjdujpeGZ1ECnrJWm8/kAOitlWSSI0
 l1Xo8Mz5sEg8rCBM7hTbhMcxnLjalN9blVaiZj+UDHRcy+p5gGDYMyY5uFoYDdA/FIgl
 sBDAilgYcrsgUfr9/uOATfmG9872OQlYbDVQTq2rvfcq6w5h1qrKejvq6aG7RHvzB/3Q
 33SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947441; x=1798552241;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pTBtUo3h0klPHxm8kzZNuwDmTo4bBnhDWHoIAOuMoYE=;
 b=WYqLUbgLOZzV9OLxDiaR8N8vt6cvp5yHCrzxRzjkxmWSCl1sc80xymIjQ0PfuAQRSt
 G0m3VmDZe2LHojjZUcyHhFrImSze8popOMMO54ejG7YrCbMaxW+wiZaFPkIfxDQgtn6v
 eZIH4m8qVSTqJI6pyy9RCO5YgMDx/a5vUXTdCoBKtgSii1yhx6tp0E+iLNT9WEJUfwdn
 aKFAXKmhMoe5hBaNSJ5lIfk6G6LUskQup43Qxej0SIiFsLtRiAw8QaXsk5efJ2Wp/C2s
 IucALI6qkfOHFvtSWHXY2bgWHyXSExKMdqXqVWvklbZTGL797vXOgrYIDfWNGGOLPVt9
 R88w==
X-Forwarded-Encrypted: i=1;
 AL+hErHROogA8WORMssoPPZVBAz1YsBhmKzyNs6SkTJUzfodP0i4oQZv4wDMmjvPVnt30LTjUFYGMCIjUR9h@nongnu.org
X-Gm-Message-State: AB4q+uFZMYuHNQLhD+ioDHOgZPlwPU3HsjwNJVA3vGAQxT6aYDKfTAP4
 e3KMo0LMSPUvIr6wnonio4Xj/t+l19U32bFfNlf9b8tBrEDpIURmMP4lL5Sjm0dD72SOGuN8IBE
 0YNqnmCkzZyh7Xqo3yRjCIuQ0zmS6DC4NXeW9GuyXjV7Lwzd6XD8MfaKN
X-Gm-Gg: AZFdTZfW9x7JIK8LOWRp41e1ENbHq5ucgRzZWolU+4LPz96l1VbjOTZAsxzFq2En+Sh
 iY0yceAIG0fXNZidOCvrZ2yS5KEgI6XKwSpRCNd99j+JBsYHR/GWq64TogYt9onUtHdsmJ5IJVp
 mds8Ff8GHvAoKRXBQS7tKsWzOaREWcW6ghYc4hBzdB4mpZEvjCSgvO87RVCGq5C5ZT5pKhPj95A
 Qg/2/woC3p2Y/L4EFhK9kZioHx1u8QcHuRVUF7eMXGh3lXUG6ILEFQ42VKZakGOL/aM1r7r0I8P
 0mP1SDX0XSRHxF1G0APkj6ti8VfjQ0feVeeEKU9I64ZWHbda0Q+1pzVkEdxRBkSzvCv7iqmfBJL
 3+Wxysgau3XyQd1m9lfzJSbu1hLhx448yiv5vQscXd107z3JipT4NfJU=
X-Received: by 2002:a05:620a:298d:b0:94e:6445:1840 with SMTP id
 af79cd13be357-9562d1849afmr302867785a.19.1797947440964; 
 Tue, 22 Dec 2026 05:50:40 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94e:6445:1840 with SMTP id
 af79cd13be357-9562d1849afmr302862885a.19.1797947440306; 
 Tue, 22 Dec 2026 05:50:40 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951e01cd18asm817860785a.41.2026.12.22.05.50.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:50:39 -0800 (PST)
Date: Tue, 22 Dec 2026 08:50:38 -0500
From: Peter Xu <peterx@redhat.com>
To: Richard Henderson <richard.henderson@linaro.org>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 QEMU Developers <qemu-devel@nongnu.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Rolnik <mrolnik@gmail.com>,
 Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: Re: memory_region_init_ram_ptr() handling of sizes that are less
 than a page
Message-ID: <ayqALnHFS03PKk5O@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <CAFEAcA-o9DoPL1D0-S3hpB1bT6iSNgy4zm1VZRSjcjxHkmUfiQ@mail.gmail.com>
 <awW88uEaJ2IKp-nY@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA-PB-tPvdXc6ZMMhanN0fPi9uvGQ=XtM0h2+uxt-JnrSg@mail.gmail.com>
 <awXafWB2p8VuG_Qh@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA8-UQPdJ4na2EXfFff+Nw547nYVDfQcK-pjLr6ykW=ThQ@mail.gmail.com>
 <0e0f553c-6741-4808-a138-bda1d327cba1@linaro.org>
 <awcFy1y-_KEvnMgn@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <feef22ce-c7a0-446b-ad3f-622845bd69ac@linaro.org>
 <aymvhPhc1yZW6u1g@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <43bbbfba-314a-433a-bbed-16754951e84f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <43bbbfba-314a-433a-bbed-16754951e84f@linaro.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:33:57AM +1100, Richard Henderson wrote:
> On 12/22/26 10:00, Peter Xu wrote:
> > On Sat, Dec 12, 2026 at 09:35:42AM +1100, Richard Henderson wrote:
> > > On 11/26/26 02:59, Peter Xu wrote:
> > > > Hi, Richard, please see the other email I sent almost the same time of
> > > > yours:
> > > > 
> > > > https://lore.kernel.org/all/awYEDAgvEbeVtrAW@zhexu-thinkpadt14gen5.rmtcaon.csb/
> > > > 
> > > > IIUC at least in current master, ram_device is not IO anymore.
> > > > 
> > > > Functional-wise, I don't yet see how the current code will change function
> > > > if we switch to using memory_region_init_ram() for the region "sram-as-io"
> > > > in for atmega_realize(), when mc->io_size < TARGET_PAGE_SIZE.
> > > > 
> > > > It should, afaiu, only set ram_device=true, but at least now it doesn't
> > > > really mean it's IO.  I also didn't see TCG has special handling of
> > > > ram_device=true.
> > > 
> > > IIRC it's the physmem subsystem and how it expects to handle stuff smaller
> > > than a page.  RAM is supposed to be in page quantities; devices can get
> > > packed into subpages.  So to have RAM on the same page as other I/O, you
> > > have to have ram pretend to be a device.
> > > 
> > > Feel free to experiment with this and correct me if stuff has changed.
> > 
> > I applied this patch:
> > 
> > ====8<====
> > diff --git a/hw/avr/atmega.c b/hw/avr/atmega.c
> > index 280f613af3..45620a16a4 100644
> > --- a/hw/avr/atmega.c
> > +++ b/hw/avr/atmega.c
> > @@ -258,13 +258,11 @@ static void atmega_realize(DeviceState *dev, Error **errp)
> >                                       OFFSET_DATA + mc->io_size, &s->sram);
> >       } else {
> >           int sram_io_size = TARGET_PAGE_SIZE - mc->io_size;
> > -        void *sram_io_mem = g_malloc0(sram_io_size);
> > 
> > -        memory_region_init_ram_device_ptr(&s->sram_io, OBJECT(dev), "sram-as-io",
> > -                                          sram_io_size, sram_io_mem);
> > +        memory_region_init_ram(&s->sram_io, OBJECT(dev), "sram-as-io",
> > +                               sram_io_size, &error_abort);
> >           memory_region_add_subregion(get_system_memory(),
> >                                       OFFSET_DATA + mc->io_size, &s->sram_io);
> > -        vmstate_register_ram(&s->sram_io, dev);
> > 
> >           memory_region_init_ram(&s->sram, OBJECT(dev), "sram",
> >                                  mc->sram_size - sram_io_size, &error_abort);
> > ====8<====
> > 
> > Then I kicked off a uno machine with:
> > 
> > $ ./qemu-system-avr -M uno -bios ~/images/avr-uno.elf -serial stdio
> > VNC server running on ::1:5900
> > Program started!
> > LED Blink
> > LED Blink
> > LED Blink
> > LED Blink
> > LED Blink
> > LED Blink
> > 
> > So I didn't hit any issue.  The image used here is fetched the same from
> > test_uno.py in our functional test:
> > 
> > https://github.com/RahulRNandan/LED_Blink_AVR/raw/c6d602cbb974a193/build/main.elf
> > 
> > However I do not know how to reproduce the issue you were working with on
> > commit 9f99, because I tried reverting 9f99 and it at least also runs..
> Thanks for investigating.
> 
> It's possible that the thing I was trying to work around is older than that.
> I've an idea that patch set sat around for a while before it managed to
> land.
> 
> I'd be delighted if every reference to "ram device" disappeared, since it no
> longer seems to be a thing.

Looks like we'll still need some flag for RAMs that owned by real devices,
or at least treated the same.  Comment of the API shows,

/**
 * memory_region_init_ram_device_ptr:  Initialize RAM device memory region from
 *                                     a user-provided pointer.
 *
 * A RAM device represents a mapping to a physical device, such as to a PCI
 * MMIO BAR of an vfio-pci assigned device.  The memory region may be mapped
 * into the VM address space and access to the region will modify memory
 * directly.  However, the memory region should not be included in a memory
 * dump (device may not be enabled/mapped at the time of the dump), and
 * operations incompatible with manipulating MMIO should be avoided.  Replaces
 * skip_dump flag.
 *
 * @mr: the #MemoryRegion to be initialized.
 * @owner: the object that tracks the region's reference count
 * @name: the name of the region.
 * @size: size of the region.
 * @ptr: memory to be mapped; must contain at least @size bytes.
 *
 * Note that this function does not do anything to cause the data in the
 * RAM memory region to be migrated; that is the responsibility of the caller.
 * (For RAM device memory regions, migrating the contents rarely makes sense.)
 */

So at least the "skip dump" will still be needed.. and it also mentioned
normally it shouldn't be migrated at all, which should be right thing to me
at least from concept.  If we can fix the migration over-shoot issue here
with the change back to normal RAM region, we also remove at least this use
case to register savevm.  So I assume most (if not all..) ram_device MRs
should not be migrated.

Thanks,

-- 
Peter Xu

