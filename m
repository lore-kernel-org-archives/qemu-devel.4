Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0437F606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PvMUeFlv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3me-00011n-GV; Tue, 22 Dec 2026 12:36:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xg3mc-00011G-Tk
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:36:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xg3ma-0003xi-VY
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:36:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797960976;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=T5Ef8dOur+1pjC1mHxLqeUrJZxsgLNmEo5dSbQUQ/NM=;
 b=PvMUeFlvGE+px9/I+9ZC8WQMJaoZWesC6Ft60Z9FrFc7f1qM4v+wjC8BMJBYooAgUxyex5
 f3+HRkJahhI/dmNVlArgspDU+fXTxY/BeDkivYUww+hSuUsweC/2NOl4vw0L0FLufSBUOA
 OArf8iLofcKv9HIM+sRUk6ClXvpmMCM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-249-jLGcRPLaM1GQTwVb2PFrbQ-1; Tue,
 22 Dec 2026 17:36:14 +0000
X-MC-Unique: jLGcRPLaM1GQTwVb2PFrbQ-1
X-Mimecast-MFC-AGG-ID: jLGcRPLaM1GQTwVb2PFrbQ_1797960973
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5529A1956049
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 17:36:13 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8287A1956086; Tue, 22 Dec 2026 17:36:12 +0000 (UTC)
Date: Tue, 22 Dec 2026 17:36:09 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: marcandre.lureau@redhat.com
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 17/27] tests/qtest: use QAPI MachineInfoList directly
Message-ID: <ayq1CdKIBzEcwZnT@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-18-berrange@redhat.com>
 <179785315051.2414377.4488174103996868933.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179785315051.2414377.4488174103996868933.b4-review@b4>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:39:10PM +0400, marcandre.lureau@redhat.com wrote:
> > The qtest_get_machines method invents a custom struct for returning
> > data from 'query-machines', which throws away most information and
> > needs custom parsing of the response. Use the QAPI MachineInfoList
> > struct directly and rely on the standard visitor to parse it.
> > 
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > Message-ID: <20261218111704.1516266-18-berrange@redhat.com>
> > ---
> >  tests/qtest/libqtest.c | 116 ++++++++++++++---------------------------
> >  1 file changed, 39 insertions(+), 77 deletions(-)
> >
> > diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
> > index c6ee2b9c457b..2b3c0d9a2b9f 100644
> > --- a/tests/qtest/libqtest.c
> > +++ b/tests/qtest/libqtest.c

> >  char *qtest_resolve_machine_alias(const char *var, const char *alias)
> >  {
> > -    struct MachInfo *machines;
> > -    int i;
> > +    MachineInfoList *machines = qtest_get_machines(NULL);
> 
> Why drop "var" argument?

No idea why I did that, i'll put it back.

> 
> > +    MachineInfoList *entry;
> >  
> > -    machines = qtest_get_machines(var);
> > -
> > -    for (i = 0; machines[i].name != NULL; i++) {
> > -        if (machines[i].alias && g_str_equal(alias, machines[i].alias)) {
> > -            return g_strdup(machines[i].name);
> > +    for (entry = machines; entry != NULL; entry = entry->next) {
> > +        MachineInfo *machine = entry->value;
> > +        if (machine->alias && g_str_equal(alias, machine->alias)) {
> > +            return g_strdup(machine->name);
> >          }
> >      }
> >  
> >      return NULL;
> >  }
> >  
> > -bool qtest_has_machine_with_env(const char *var, const char *machine)
> > +bool qtest_has_machine_with_env(const char *var, const char *machname)
> >  {
> > -    struct MachInfo *machines;
> > -    int i;
> > +    MachineInfoList *machines = qtest_get_machines(NULL);
> 
> same
> 
> -- 
> Marc-André Lureau <marcandre.lureau@redhat.com>
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


