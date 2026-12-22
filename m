Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF42B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CAH2gVKo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg0tz-0005Tl-15; Tue, 22 Dec 2026 09:31:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg0ts-0005TF-1k
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:31:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg0tq-0006pz-GT
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:31:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797949893;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=J7BoFSJE42dBJRSF/qJOw5xTkn/COQbgD+KglsqiZ30=;
 b=CAH2gVKoXebzvrQMA7CZMDIvbko/CIUKdx672CXstm3Hb3mos5+aAMR4K74/weUapFXgt2
 pX4gD/FvnnblroRm8+HUDvA/14VAWQ1Ka7Z6MSYFb69gOdvVJpbcTnrWNBgDJRQJklIgaA
 xYET1EVvYFLqAZ/0IFMfbBptp1qYTvE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-643-_NLHmWihNkybvtC_gmFKww-1; Tue,
 22 Dec 2026 14:31:29 +0000
X-MC-Unique: _NLHmWihNkybvtC_gmFKww-1
X-Mimecast-MFC-AGG-ID: _NLHmWihNkybvtC_gmFKww_1797949888
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D57611956089; Tue, 22 Dec 2026 14:31:27 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9E1BB180197E; Tue, 22 Dec 2026 14:31:25 +0000 (UTC)
Date: Tue, 22 Dec 2026 08:31:22 -0600
From: Eric Blake <eblake@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com, 
 lukasstraub2@web.de
Subject: Re: [PATCH RFC 04/23] block/monitor: Specialize nbd_server_add()
 some more
Message-ID: <ayqJSLCjw5WAm0UW@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-5-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222070618.636228-5-armbru@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

On Tue, Dec 22, 2026 at 08:05:59AM +0100, Markus Armbruster wrote:
> The previous commit made nbd_server_add() a copy of
> qmp_nbd_server_add() with fewer parameters: it takes only a few
> members of NbdServerAddOptions instead of the entire struct, then
> wraps the members in the struct.
> 
> Struct member @bitmap remains null.  Delete the code for non-null
> @bitmap.
> 
> The QAPI_CLONE_MEMBERS() clones two members: @name and @description.
> The latter remains null.  Replace the QAPI_CLONE_MEMBERS() by a simple
> initializer for @name.
> 
> Signed-off-by: Markus Armbruster <armbru@redhat.com>
> ---
>  block/monitor/block-hmp-cmds.c | 13 +------------
>  1 file changed, 1 insertion(+), 12 deletions(-)
> 
> diff --git a/block/monitor/block-hmp-cmds.c b/block/monitor/block-hmp-cmds.c
> index 8aadbcc0ab4..52e755fc5a3 100644
> --- a/block/monitor/block-hmp-cmds.c
> +++ b/block/monitor/block-hmp-cmds.c
> @@ -409,19 +409,8 @@ static void nbd_server_add(const char *device, const char *name,
>          .node_name              = g_strdup(bdrv_get_node_name(bs)),
>          .has_writable           = arg->has_writable,
>          .writable               = arg->writable,
> +        .u.nbd.name             = g_strdup(arg->name),
>      };
> -    QAPI_CLONE_MEMBERS(BlockExportOptionsNbdBase, &export_opts->u.nbd,
> -                       qapi_NbdServerAddOptions_base(arg));
> -    if (arg->bitmap) {
> -        BlockDirtyBitmapOrStr *el = g_new(BlockDirtyBitmapOrStr, 1);

Well, that fixes part of the dead code I noticed in the previous
patch. Not sure if it is better to keep this as a separate commit or
squash the two together.

> -
> -        *el = (BlockDirtyBitmapOrStr) {
> -            .type = QTYPE_QSTRING,
> -            .u.local = g_strdup(arg->bitmap),
> -        };
> -        export_opts->u.nbd.has_bitmaps = true;
> -        QAPI_LIST_PREPEND(export_opts->u.nbd.bitmaps, el);
> -    }
>  
>      /*
>       * Unlike block-export-add, this doesn't complain when a read-only
> -- 
> 2.56.1
> 
> 

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


