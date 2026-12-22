Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64A9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NoNuOlPo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg87c-0001sc-Em; Tue, 22 Dec 2026 17:14:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg87Z-0001s9-Ak
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 17:14:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg87W-0001dW-AR
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 17:14:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797977648;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=5M/Wja7mGlFk7Z3nf223OHtHFfxXkzSKAnuFnsiXjd0=;
 b=NoNuOlPoctyaKVZpsR6Z8blhkDz8pqgDVF9/d4Ii4rRPoGw7eHgOCZ1tXdXrTOFCWfyBBf
 vV+RnxfbNIrlXj14B/PbZZWXawPMlZ2lqurv+BcLAzKV8b+6my6CQ9CIzmg/lxBB9CygfS
 uw5dKSc5H5GzYA1Vd6VUnp1Qi1ezSwY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-668-GTjDrrW5MS-teJCJCYc9Dg-1; Tue,
 22 Dec 2026 22:14:04 +0000
X-MC-Unique: GTjDrrW5MS-teJCJCYc9Dg-1
X-Mimecast-MFC-AGG-ID: GTjDrrW5MS-teJCJCYc9Dg_1797977643
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D41F5180036E; Tue, 22 Dec 2026 22:14:02 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EF8871800BFC; Tue, 22 Dec 2026 22:14:00 +0000 (UTC)
Date: Tue, 22 Dec 2026 16:13:58 -0600
From: Eric Blake <eblake@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com, 
 lukasstraub2@web.de
Subject: Re: [PATCH RFC 21/23] qapi/block-export: Fix block-export-add
 defaults documentation
Message-ID: <ayr16AvZXZPfNBXh@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-22-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222070618.636228-22-armbru@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

On Tue, Dec 22, 2026 at 08:06:16AM +0100, Markus Armbruster wrote:
> Argument @name is documented to default to @device.  No such argument
> exists.  It actually defaults to @node-name.
> 
> @name and its documentation was shared with nbd-server-add, where it
> did default to @device.  The removal of nbd-server-add has made the
> mistake easier to see.
> 
> Argument @allocation-depth lacks default documentation.  Fix that, and
> drop the superfluous (since 5.2).
> 
> Signed-off-by: Markus Armbruster <armbru@redhat.com>
> ---
>  qapi/block-export.json | 5 ++---
>  block/export/export.c  | 1 -
>  2 files changed, 2 insertions(+), 4 deletions(-)
>

Reviewed-by: Eric Blake <eblake@redhat.com>

> +++ b/block/export/export.c
> @@ -404,7 +404,6 @@ BlockExportInfoList *qmp_query_block_exports(Error **errp)
>              .node_name      = g_strdup(bdrv_get_node_name(blk_bs(exp->blk))),
>              .shutting_down  = !exp->user_owned,
>          };
> -
>          QAPI_LIST_APPEND(tail, info);
>      }

Spurious hunk?  Doesn't hurt, but I wonder if it fits better in a
different commit.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


