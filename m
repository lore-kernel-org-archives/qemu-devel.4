Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEC9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hXJr1rZY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1mU-0001Ei-3Q; Tue, 22 Dec 2026 10:28:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg1mS-0001E8-QU
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:28:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg1mP-0001l0-2a
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:28:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797953273;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=bIcFctGCqW8bJ9HAGUdfybFmFSwr9Xd8SUJ5zruq2xI=;
 b=hXJr1rZYS+0oJUg8+twioJTGInGTkOuPLQZ6mqMTgrevl2KWR22wlq+kcktc8LhIRv9p4z
 GQpOoy3qoMabMBVJ5TvFNh9yTr+P0G2BfRReQWB1AvuaP9kmHxPnR6yAJTXng23MuzCqn7
 YaVUhedPCUhyEdh7yn91a6TI9kVzR4w=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-571-w6v2i1N0PHCtmloLIoF2UQ-1; Tue,
 22 Dec 2026 15:27:48 +0000
X-MC-Unique: w6v2i1N0PHCtmloLIoF2UQ-1
X-Mimecast-MFC-AGG-ID: w6v2i1N0PHCtmloLIoF2UQ_1797953267
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A8C531955D54; Tue, 22 Dec 2026 15:27:27 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BC42719560AA; Tue, 22 Dec 2026 15:27:25 +0000 (UTC)
Date: Tue, 22 Dec 2026 09:27:23 -0600
From: Eric Blake <eblake@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com, 
 lukasstraub2@web.de
Subject: Re: [PATCH RFC 06/23] block/monitor: Wean HMP off
 qmp_nbd_server_remove()
Message-ID: <ayqVe3Frsi2pJctL@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-7-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222070618.636228-7-armbru@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:06:01AM +0100, Markus Armbruster wrote:
> QMP command nbd-server-remove is deprecated.  Its handler
> qmp_nbd_server_remove() is still called by hmp_nbd_server_remove().
> 
> To prepare for qmp_nbd_server_remove()'s removal, add a specialized
> copy of it next to its HMP user, and call that instead.
> 
> Signed-off-by: Markus Armbruster <armbru@redhat.com>
> ---
>  block/monitor/block-hmp-cmds.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/block/monitor/block-hmp-cmds.c b/block/monitor/block-hmp-cmds.c
> index c9e9d8e1f29..a6b87dccfe2 100644
> --- a/block/monitor/block-hmp-cmds.c
> +++ b/block/monitor/block-hmp-cmds.c
> @@ -498,14 +498,30 @@ void hmp_nbd_server_add(MonitorHMP *hmp, const QDict *qdict)
>      hmp_handle_error(hmp, local_err);
>  }
>  
> +static void nbd_server_remove(const char *name,
> +                              BlockExportRemoveMode mode,
> +                              Error **errp)
> +{
> +    BlockExport *exp;
> +
> +    exp = blk_exp_find(name);
> +    if (exp && exp->drv->type != BLOCK_EXPORT_TYPE_NBD) {
> +        error_setg(errp, "Block export '%s' is not an NBD export", name);
> +        return;
> +    }
> +
> +    qmp_block_export_del(name, true, mode, errp);

On my first read, I found it odd that you warn for an existing but
non-NBD export, but fall through for a missing export. But checking
qmp_block_export_del(), that starts with providing the error "Export
'%s' is not found" if (a repeated) blk_exp_find returns NULL. Works
for me.

Reviewed-by: Eric Blake <eblake@redhat.com>

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


