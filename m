Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BF3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IEF2c6oE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg58U-0006ka-SZ; Tue, 22 Dec 2026 14:02:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg58R-0006jz-Kg
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:02:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xg58P-0000X5-HA
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:02:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797966172;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=aM4poVt1bDTMTs0WIa2UaMyVQ0AIK8e1JumfC+bqhcY=;
 b=IEF2c6oEpKmlLMWo92aN6xVev3zbyqACtufXEdVrZbtv5lsKjsjxugxodRXJiMbTOKAOd1
 D7QBiwDvu98W7Ga7sEtJOt3kf6ruIFyYvXvR5weaLsn9IHBuij8p2Jnjvqd2aFUCVVG8cv
 FSZgRU2JGqkXKjKa+4fYHyaLd9GHOQ4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-324-jESuR9UDPT-AUm776WAsIQ-1; Tue,
 22 Dec 2026 19:02:48 +0000
X-MC-Unique: jESuR9UDPT-AUm776WAsIQ-1
X-Mimecast-MFC-AGG-ID: jESuR9UDPT-AUm776WAsIQ_1797966167
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 590E61800480; Tue, 22 Dec 2026 19:02:47 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8C6EE428; Tue, 22 Dec 2026 19:02:45 +0000 (UTC)
Date: Tue, 22 Dec 2026 13:02:42 -0600
From: Eric Blake <eblake@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com, 
 lukasstraub2@web.de
Subject: Re: [PATCH RFC 19/23] nbd: Drop deprecated nbd-server-add,
 nbd-server-remove
Message-ID: <ayrFSks3r_U1lYOK@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-20-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222070618.636228-20-armbru@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:06:14AM +0100, Markus Armbruster wrote:
> Iotest 140 tests automatic removal of export when the node goes away.
> Applies only exports made with nbd-server-add.  Delete the test.
> 
> Iotest 205 is (FIXME partly?) redundant with 307.  Delete it.
> 
> FIXME iotests 147 and 194 still use nbd-server-add!
> 
> FIXME docs/block-replication.txt docs/system/qemu-colo.rst still use
> nbd-server-add!

> +++ b/docs/about/deprecated.rst
> @@ -113,13 +113,6 @@ Use argument value ``null`` instead.
>  
>  Use arguments ``base-node`` and ``top-node`` instead.
>  
> -``nbd-server-add`` and ``nbd-server-remove`` (since 5.2)
> -''''''''''''''''''''''''''''''''''''''''''''''''''''''''
> -
> -Use the more generic commands ``block-export-add`` and ``block-export-del``
> -instead.  As part of this deprecation, where ``nbd-server-add`` used a
> -single ``bitmap``, the new ``block-export-add`` uses a list of ``bitmaps``.
> -
>  ``query-qmp-schema`` return value member ``values`` (since 6.2)
>  '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
>  
> diff --git a/docs/about/removed-features.rst b/docs/about/removed-features.rst
> index 3a05891db2b..46edb4b6ec9 100644
> --- a/docs/about/removed-features.rst
> +++ b/docs/about/removed-features.rst
> @@ -810,6 +810,13 @@ so the concept of an 'unavailable' trace event no longer exists.
>  The ``TraceEventState`` value ``unavailable`` can thus never
>  be reported and has been removed from the schema.
>  
> +``nbd-server-add`` and ``nbd-server-remove`` (removed in 8.0)
> +'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
> +
> +Replaced by the more generic commands ``block-export-add`` and
> +``block-export-del``.  Where ``nbd-server-add`` used a single
> +``bitmap``, ``block-export-add`` uses a list of ``bitmaps``.

The rest of this series provides ample demonstrations of these
conversions. I don't know if the text would be any more helpful if we
mapped all the fields (such as 'device=' changing to duplicated 'id='
and 'node-name=')

> +
>  Human Monitor Protocol (HMP) commands
>  -------------------------------------
>  
> diff --git a/docs/block-replication.txt b/docs/block-replication.txt
> index e1b28a6cc11..ff58fb883f6 100644
> --- a/docs/block-replication.txt
> +++ b/docs/block-replication.txt
> @@ -156,6 +156,7 @@ Primary:
>           children.0.driver=raw
>  
>    Run qmp command in primary qemu:
> +.. TODO either use a proper QMP command, or use HMP
>      { "execute": "human-monitor-command",
>        "arguments": {
>            "command-line": "drive_add -n buddy driver=replication,mode=primary,file.driver=nbd,file.host=xxxx,file.port=xxxx,file.export=colo1,node-name=nbd_client1"

Thank you for what you've done so far. Are you wanting me to prepare
the final few patches for the outstanding FIXMEs and repost this as a
non-RFC series?

> +++ b/qapi/block-export.json
> @@ -211,49 +211,6 @@
>              '*logical-block-size': 'size',
>              '*serial': 'str' } }
>  
> -##
> -# @NbdServerAddOptions:

A long time coming!

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


