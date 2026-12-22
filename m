Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B223606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gPefDtp0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3k2-00004s-0U; Tue, 22 Dec 2026 12:33:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xg3jy-0008Vt-TI
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:33:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xg3jx-000557-2K
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:33:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797960812;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4VAfgTQRciEMVKRDF2YFA4jaMZ0s8bdWMzSjh/4DnTs=;
 b=gPefDtp04Pz9lOmlXmYL/e7M7lY2kBp7tGB7ze6WyFX4bHlhS+TptNV/vPV900BmHXZ+8j
 IIyW3Rh1rRWbbqnP+CqEp+8epz8rV1TlqGUvoQZN4uOeQChQix5uXXKmUVG/Y3NYwTq400
 wgF54rdhjufhY87gCyJL7P8jLH7kyPE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-380-lvrCwDJINTOCXJegU0HMNw-1; Tue,
 22 Dec 2026 17:33:29 +0000
X-MC-Unique: lvrCwDJINTOCXJegU0HMNw-1
X-Mimecast-MFC-AGG-ID: lvrCwDJINTOCXJegU0HMNw_1797960808
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 236B7195608D; Tue, 22 Dec 2026 17:33:28 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 61958180034C; Tue, 22 Dec 2026 17:33:27 +0000 (UTC)
Date: Tue, 22 Dec 2026 17:33:24 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 11/27] hw: add 'secure' marker to built-in devices for
 s390x machines
Message-ID: <ayq0ZJsgrJdYoFgs@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-12-berrange@redhat.com>
 <437a572f-be4c-41f2-a4ae-29b4ac30b753@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <437a572f-be4c-41f2-a4ae-29b4ac30b753@linux.ibm.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

On Mon, Dec 21, 2026 at 08:02:26AM +0100, Christian Borntraeger wrote:
> Am 18.12.26 um 12:16 schrieb Daniel P. Berrangé:
> > Mark the devices built-in to the various secure s390x machine
> > types as secure.
> > 
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >   hw/intc/s390_flic.c       | 2 ++
> >   hw/s390x/css-bridge.c     | 1 +
> >   hw/s390x/event-facility.c | 1 +
> >   hw/s390x/ipl.c            | 1 +
> >   hw/s390x/s390-skeys.c     | 2 ++
> >   hw/s390x/s390-stattrib.c  | 2 ++
> >   hw/s390x/sclp.c           | 1 +
> >   hw/s390x/sclpcpi.c        | 1 +
> >   hw/s390x/sclpcpu.c        | 1 +
> >   hw/s390x/sclpquiesce.c    | 1 +
> >   10 files changed, 13 insertions(+)
> 
> can you cc qemu-s390x?
> 
> > 
> > diff --git a/hw/intc/s390_flic.c b/hw/intc/s390_flic.c
> > index b5256b3ba88..97ef18a6f7b 100644
> > --- a/hw/intc/s390_flic.c
> > +++ b/hw/intc/s390_flic.c
> > @@ -493,6 +493,7 @@ static const TypeInfo qemu_s390_flic_info = {
> >       .instance_size = sizeof(QEMUS390FLICState),
> >       .instance_init = qemu_s390_flic_instance_init,
> >       .class_init    = qemu_s390_flic_class_init,
> > +    .secure        = true,
> >   };
> > @@ -502,6 +503,7 @@ static const TypeInfo s390_flic_common_info = {
> >       .instance_size = sizeof(S390FLICState),
> >       .class_init    = s390_flic_class_init,
> >       .class_size    = sizeof(S390FLICStateClass),
> > +    .secure        = true,
> >   };
> 
> You should also mark
> kvm-s390-flic, kvm-s390-skeys, kvm-s390-stattrib and ap-bridge. The qtest does
> not use KVM so it missed that we have some devices for kvm/tcg split.

Hmm, and *not* mark the non-KVM versions, since we don't intend the
TCG codepath to be secure.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


