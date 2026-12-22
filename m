Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6B2606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aN9svPau
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg0vJ-0005uc-2Q; Tue, 22 Dec 2026 09:33:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg0vI-0005uT-2E
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:33:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg0vG-00041w-3l
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:33:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797949980;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=za2VdZ9C3oaxUMDJQZgq03WoKWt+N3d5N9Yrgpx1zpk=;
 b=aN9svPauCPxocavAmYCI/OlsC82fWAWGZn8jja2BwCphPCRzjSLADowIUZ6TxL5E2qmqbR
 f+VfJ8sMQ19+ArZjyFG0mxWwL78Go1R8XycISL+mJv2qoMc3hEF0l/n1zE2eIGgqKhoKZu
 onvvU8rBIuRV1ZpR7BRYsAUJEqiQj1c=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-179--IPzMKjANICqf3c8u1kExg-1; Tue,
 22 Dec 2026 14:32:59 +0000
X-MC-Unique: -IPzMKjANICqf3c8u1kExg-1
X-Mimecast-MFC-AGG-ID: -IPzMKjANICqf3c8u1kExg_1797949977
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 75AE6180047A; Tue, 22 Dec 2026 14:32:57 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7A97F1956086; Tue, 22 Dec 2026 14:32:55 +0000 (UTC)
Date: Tue, 22 Dec 2026 08:32:52 -0600
From: Eric Blake <eblake@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com, 
 lukasstraub2@web.de
Subject: Re: [PATCH RFC 05/23] block/monitor: Stop wrapping nbd_server_add()
 arguments in a struct
Message-ID: <ayqJz9yWP7_BSLkX@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-6-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222070618.636228-6-armbru@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:06:00AM +0100, Markus Armbruster wrote:
> Signed-off-by: Markus Armbruster <armbru@redhat.com>
> ---
>  block/monitor/block-hmp-cmds.c | 23 ++++++++---------------
>  1 file changed, 8 insertions(+), 15 deletions(-)
> 
> diff --git a/block/monitor/block-hmp-cmds.c b/block/monitor/block-hmp-cmds.c
> index 52e755fc5a3..c9e9d8e1f29 100644
> --- a/block/monitor/block-hmp-cmds.c
> +++ b/block/monitor/block-hmp-cmds.c
> @@ -381,35 +381,28 @@ void hmp_snapshot_delete_blkdev_internal(MonitorHMP *hmp, const QDict *qdict)
>  static void nbd_server_add(const char *device, const char *name,
>                             bool writable, Error **errp)
>  {
> -    NbdServerAddOptions options = {
> -        .device         = (char *)device,
> -        .name           = (char *)name,
> -        .has_writable   = true,
> -        .writable       = writable,
> -    };
> -    NbdServerAddOptions *arg = &options;
>      BlockExport *export;
>      BlockDriverState *bs;
>      BlockBackend *on_eject_blk;
>      BlockExportOptions *export_opts;
>  
> -    bs = bdrv_lookup_bs(arg->device, arg->device, errp);
> +    bs = bdrv_lookup_bs(device, device, errp);
>      if (!bs) {
>          return;
>      }
>  
> -    if (!arg->name) {
> -        arg->name = g_strdup(arg->device);
> +    if (!name) {
> +        name = g_strdup(device);

Still allocating a name that doesn't get freed later, but it does look
cleaner without the temporary struct.

>      }
>  
>      export_opts = g_new(BlockExportOptions, 1);
>      *export_opts = (BlockExportOptions) {
>          .type                   = BLOCK_EXPORT_TYPE_NBD,
> -        .id                     = g_strdup(arg->name),
> +        .id                     = g_strdup(name),
>          .node_name              = g_strdup(bdrv_get_node_name(bs)),
> -        .has_writable           = arg->has_writable,
> -        .writable               = arg->writable,
> -        .u.nbd.name             = g_strdup(arg->name),
> +        .has_writable           = true,
> +        .writable               = writable,
> +        .u.nbd.name             = g_strdup(name),
>      };
>  
>      /*
> @@ -431,7 +424,7 @@ static void nbd_server_add(const char *device, const char *name,
>       * Remove the export when the named BlockBackend used for @device
>       * goes away.
>       */
> -    on_eject_blk = blk_by_name(arg->device);
> +    on_eject_blk = blk_by_name(device);
>      if (on_eject_blk) {
>          nbd_export_set_on_eject_blk(export, on_eject_blk);
>      }
> -- 
> 2.56.1
> 
> 

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


