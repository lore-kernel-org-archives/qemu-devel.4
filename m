Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29147606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bBK6rdUO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1uD-00031y-5y; Tue, 22 Dec 2026 10:36:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg1tw-0002yQ-S8
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:35:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg1tv-00080y-FA
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:35:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797953742;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kT82kz5G6Ll/St5y5ouoelywj0IRgZydMplujNKYIio=;
 b=bBK6rdUOafo/f97KogDEMmpTzPurUAl/WSBt0c5XuXF6gSN4RmbKxW5HgACynlt1e0PAIa
 +kOP0lz8oYWBi6rtH+CTJoxSIjCOSPOI5rRXdkogPji+ag5/u15xwe520DprCx2GR1Gfy2
 Y1JPo4aCbTgrvC82Jz5Qa/IJrXCjZgQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-640-Y-_z0hNfNyiEqSSJ3xOHfw-1; Tue,
 22 Dec 2026 15:35:38 +0000
X-MC-Unique: Y-_z0hNfNyiEqSSJ3xOHfw-1
X-Mimecast-MFC-AGG-ID: Y-_z0hNfNyiEqSSJ3xOHfw_1797953737
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E33EB180047B; Tue, 22 Dec 2026 15:35:36 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0EA3F30002DD; Tue, 22 Dec 2026 15:35:34 +0000 (UTC)
Date: Tue, 22 Dec 2026 09:35:32 -0600
From: Eric Blake <eblake@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com, 
 lukasstraub2@web.de
Subject: Re: [PATCH RFC 07/23] qapi/block-export: Wean doc comments off
 nbd-server-add
Message-ID: <ayqXrCE9TLEeviox@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-8-armbru@redhat.com>
 <ayqXaSlDzcxztzhm@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayqXaSlDzcxztzhm@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:30:20AM -0600, Eric Blake wrote:
> On Tue, Dec 22, 2026 at 08:06:02AM +0100, Markus Armbruster wrote:
> > QMP command nbd-server-add is deprecated.  Belatedly update doc
> > comments to refer to its replacement block-export-add instead.
> > 
> > Signed-off-by: Markus Armbruster <armbru@redhat.com>
> > ---
> >  qapi/block-export.json | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Reviewed-by: Eric Blake <eblake@redhat.com>

On second thought,

>  # @nbd-server-stop:
>  #     Stop QEMU's embedded NBD server, and unregister all devices
> -#     previously added via `nbd-server-add`.
> +#     previously added via `block-export-add`.
>  #

Is it possible to block-export-add a device to something _other_ than
an active NBD server (for example, using block-export-add to expose a
FUSE device), at which point, stopping the NBD server only unregisters
the block-export-add devices that were added for NBD, rather than all
such devices? Not sure of the best way to capture that, maybe:

...and unregister all NBD devices previously added via `block-export-add`

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


