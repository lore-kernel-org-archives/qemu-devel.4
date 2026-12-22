Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E4606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N6HE/do9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Zj-000593-I2; Tue, 22 Dec 2026 12:22:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xg3Zf-00058i-8J
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:22:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xg3Zc-0005r7-FQ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:22:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797960169;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=X37APxv6DukaojgcmBXYXKKLcqEJiaxGSptVW+xtl+U=;
 b=N6HE/do9q4zW6FAnQSlVorO/o/JfoqUF6VQgZOfzwxuwhmu6HZmGmYWWJt+H+a6GRe0dR+
 43UVI8jXfU0KgR1UJ36iX7JP2sO9aJTJWqY6t/4riXT1fmSOM0MB2VKsPoZq4m/P2lXmzY
 pKl4yj0TL/Ncdo9ebY1BlOvCTd66zRA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-253-hYjxRqKvM_CDjrxd19UdwQ-1; Tue,
 22 Dec 2026 17:22:46 +0000
X-MC-Unique: hYjxRqKvM_CDjrxd19UdwQ-1
X-Mimecast-MFC-AGG-ID: hYjxRqKvM_CDjrxd19UdwQ_1797960166
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 08BF118004FC
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 17:22:46 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 47244420; Tue, 22 Dec 2026 17:22:44 +0000 (UTC)
Date: Tue, 22 Dec 2026 17:22:42 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 05/27] hw/vfio: remove 'secure' tag from iommufd objects
Message-ID: <ayqx4oxYuXRtnYqJ@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-6-berrange@redhat.com>
 <290b1467-da43-4110-aaef-18f49d106dc3@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <290b1467-da43-4110-aaef-18f49d106dc3@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:12:06AM +0100, Cédric Le Goater wrote:
> Hello,
> 
> On 12/18/26 12:16, Daniel P. Berrangé wrote:
> > These objects do not inherit from TYPE_DEVICE, so are out of scope
> > for security tagging at this time.
> 
> "container and host IOMMU" objects would be a better name for these
> objects.
> 
> I don't understand "out of scope". vfio-pci relies heavily on these
> objects to interact with the host IOMMU and a bug in their code could
> break the isolation guarantee vfio-pci provides.
> 
> Is it because TYPE_VFIO_IOMMU_IOMMUFD, TYPE_VFIO_IOMMU_SPAPR,
> TYPE_HOST_IOMMU_DEVICE_IOMMUFD_VFIO are internal backend
> objects and not selectable by the user ?

It is "out of scope" in the sense that we're only validating the
'secure' tag against classes that are devices, accelerators or
machine types currently.

> Or is it covered by a fully-tagged config : secure machine +
> secure accel + vfio-pci ?

Implicitly it is in scope, if it is used by a secure
type, we're just not tagging types that we are not
validating in code.

> Would it be consistent to tag the abstract parents instead ?

Later in this series, we tag all parent classes, whose
child has a "secure" tag set.


> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >   hw/vfio/iommufd.c | 2 --
> >   hw/vfio/spapr.c   | 1 -
> >   2 files changed, 3 deletions(-)
> > 
> > diff --git a/hw/vfio/iommufd.c b/hw/vfio/iommufd.c
> > index 97f6470643f..90ddb54f4c3 100644
> > --- a/hw/vfio/iommufd.c
> > +++ b/hw/vfio/iommufd.c
> > @@ -1061,12 +1061,10 @@ static const TypeInfo types[] = {
> >           .parent = TYPE_VFIO_IOMMU,
> >           .instance_size = sizeof(VFIOIOMMUFDContainer),
> >           .class_init = vfio_iommu_iommufd_class_init,
> > -        .secure = true,
> >       }, {
> >           .name = TYPE_HOST_IOMMU_DEVICE_IOMMUFD_VFIO,
> >           .parent = TYPE_HOST_IOMMU_DEVICE_IOMMUFD,
> >           .class_init = hiod_iommufd_vfio_class_init,
> > -        .secure = true,
> >       }
> >   };
> > diff --git a/hw/vfio/spapr.c b/hw/vfio/spapr.c
> > index 1027c434c07..42690e4323d 100644
> > --- a/hw/vfio/spapr.c
> > +++ b/hw/vfio/spapr.c
> > @@ -544,7 +544,6 @@ static const TypeInfo types[] = {
> >           .parent = TYPE_VFIO_IOMMU_LEGACY,
> >           .instance_size = sizeof(VFIOSpaprContainer),
> >           .class_init = vfio_iommu_spapr_class_init,
> > -        .secure = true,
> >       },
> >   };
> 
> 
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


