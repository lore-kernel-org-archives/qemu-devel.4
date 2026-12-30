Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF0F606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PWFg8zt5;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZK54KJTB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiyvI-0002Bc-Gt; Wed, 30 Dec 2026 14:01:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xiyvH-0002BO-9j
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 14:01:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xiyvE-0002KF-V7
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 14:01:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798657273;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Z6LqsHilcXm2xDpH59nOhvsUMcN0iDQjYMdmCu7pmec=;
 b=PWFg8zt5+lCpaNn6dCrRWyuU1Zvtp2DStk2wQXXA0ysYabWBKnM2QV+zuRjySgjxDp00S/
 Tt/ECGM+MFnoUIMp+8ECGKM2I2sv7Bi4GIqtvViwrzrUM53mdtaFVqRBbNvDNCqqDpikFr
 qLKFyGAWxzpwJ44onb2h75hdKxF7eZo=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-126-kqo03KqjOGmfv4aP1jowPQ-1; Wed, 30 Dec 2026 19:01:11 +0000
X-MC-Unique: kqo03KqjOGmfv4aP1jowPQ-1
X-Mimecast-MFC-AGG-ID: kqo03KqjOGmfv4aP1jowPQ_1798657271
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9247a0375b4so92744286d6.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798657271; x=1799262071; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Z6LqsHilcXm2xDpH59nOhvsUMcN0iDQjYMdmCu7pmec=;
 b=ZK54KJTB9YJwWEx8pM0QjD2RHgVDKKz0VFia2L3ySCCfFPgSuWXBl2jAESYnGIGFb2
 hN+RjCNXHL1iVUCCfO4jqUQDhsmW3FxsyUc7lGrRIQtVGedOwQ+j3oh4bbJ7/QpkhFui
 FroQ+qu1CFkSzbvbxyH3n0uVr65NgvIh90buBnuFQUvLvwKKjDvuS2CufDux0A4Gya1m
 9R6eUM74S+Dfs7dtvxdCz6C7EbblDhwrZ9kxGFC2dkYDMBIIgKGUNC58gT6A6vWPuoLS
 5nJcUNRjPTT5APrTOrsJYJncMBdWGUyLKJX5EyxasAI44xTacoVU4culeEogYpUErZOH
 Lq3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798657271; x=1799262071;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z6LqsHilcXm2xDpH59nOhvsUMcN0iDQjYMdmCu7pmec=;
 b=IdygbNf1ba8ay9k7kUxY9SVa3/e11G391ttU7qIFYcBruvUiPoLVgeVEYWPIwVK9KN
 f1lxWHg6znnv5OFfI6lBeTP7aLx4C44GhEGTBdw1a0vg4Mibcn7tPNVN9OgnntKCHpaF
 8HrkyKBICBcJMQZRjVgYHgMEQd9shuDuaWSVULMVHPzvR3myfhzqcj2y95S0pPMsUwIM
 91fLnjF9Utqh668BdKgGlGGCiFXLMWd0Vohhm+WvfIEVirrGBaLdPgRPWlaXUCK72z2i
 uTCEz8YNXa+Eh5FNCIaD80ugPeZ16QINoOc/qd8dIUUKIXdk4QHofr/cLY5Uoy1Kg6Sw
 2RkA==
X-Forwarded-Encrypted: i=1;
 AL+hErG1yI3G31ix3+BFDr6ZiTHycNVuWTM1zMbr046SqmlI8iW3J2k0j4qbZPnEKEeDyCC4jIaGO51FU+MX@nongnu.org
X-Gm-Message-State: AB4q+uGlzKViW0v4E2lYw9BjDOQko/2sb/IglCfxn8t0cE9mUfZDz/LH
 ImTlOCKKvwPktNkkYWbPtuR+ooQIxNMfXEWq1+INlD7CfgBMCDkGZH8kzomh9179uAGF/vma6fi
 nOIOoWDsZKRddZknPWhjsc/gukI1kZWCIA3sTH00NXTCv6FU90N8aVUDT
X-Gm-Gg: AZFdTZfcHUrOqH+GgDGWSd1u9V4sfMRXkeB/MZTe7hkOO49UcX6f5rP99phzJLtRXvO
 Ka3KO4LVxKeQhfbIBYkRQmvN5t2LVMhkxDxJlV1wDblw/QA7j2Y4h9kOilcjA/MwWwaXPxWhDyu
 n+oOx79vCktMyx098rTMKaQBURafTh4a9hYwt7pvFhfRqg9g+a7xi2Zj2ddvxs0ZTB6/UwkzmiX
 rnFHvNIdgeHeozhReHQMFAATSxPnY/Actlwz7zpv6mmV+XeoOk5MZihIC795+t4hop2c+OIMhOO
 ovFOESy/09plkR1psABjGevpmgXVFfstAQJK/k4ThcxhnYJBz393o5spjOJ+OVSqqHVU8hko/zk
 ZMTsrCzro5biU/fsUVvEO2FhagtUnKSD4v8bh/uzO2lSP79YKyHwZmEk=
X-Received: by 2002:ac8:5d94:0:b0:560:3d60:c7e3 with SMTP id
 d75a77b69052e-5608f48ce1emr496838301cf.57.1798657270788; 
 Wed, 30 Dec 2026 11:01:10 -0800 (PST)
X-Received: by 2002:ac8:5d94:0:b0:560:3d60:c7e3 with SMTP id
 d75a77b69052e-5608f48ce1emr496837451cf.57.1798657270224; 
 Wed, 30 Dec 2026 11:01:10 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68591fsm285714351cf.27.2026.12.30.11.01.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 11:01:09 -0800 (PST)
Date: Wed, 30 Dec 2026 14:01:08 -0500
From: Peter Xu <peterx@redhat.com>
To: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
Cc: farosas@suse.de, pbonzini@redhat.com, qemu-devel@nongnu.org
Subject: Re: [PATCH] migration: Keep MigrationState alive during device
 shutdown
Message-ID: <azVU9JB8DG0EIzJ0@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261230150606.2147690-1-vsementsov@yandex-team.ru>
 <azU2u28Mhu0PW4sF@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <0e52e55b-6f4a-43ce-a57e-5a2ef2f11813@yandex-team.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <0e52e55b-6f4a-43ce-a57e-5a2ef2f11813@yandex-team.ru>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 09:10:28PM +0300, Vladimir Sementsov-Ogievskiy wrote:
> On 30.12.26 19:52, Peter Xu wrote:
> > On Wed, Dec 30, 2026 at 06:06:05PM +0300, Vladimir Sementsov-Ogievskiy wrote:
> > > When a VFIO device fails to stop during vm_shutdown(), its VM state
> > > change handler calls migration_file_set_error(). This takes the
> > > migration object's qemu_file_lock, which may already have been
> > > destroyed by migration_shutdown().
> > > 
> > > A VFIO stop timeout may trigger an assertion:
> > > 
> > >    ../util/qemu-thread-posix.c: qemu_mutex_lock_impl:
> > >    Assertion `mutex->initialized' failed.
> > > 
> > >    #6  __assert_fail
> > >    #7  qemu_mutex_lock_impl
> > >    #8  qemu_mutex_lock_impl
> > >    #9  qemu_lockable_mutex_lock
> > >    #10 qemu_lockable_lock
> > >    #11 qemu_lockable_auto_lock
> > >    #12 migration_file_set_error (ret=-110, ...)
> > >    #13 vfio_vmstate_change (..., running=false, state=RUN_STATE_SHUTDOWN)
> > >    #14 vm_state_notify (..., state=RUN_STATE_SHUTDOWN)
> > >    #15 do_vm_stop (state=RUN_STATE_SHUTDOWN, send_stop=false)
> > >    #16 vm_shutdown
> > >    #17 qemu_cleanup
> > >    #18 qemu_default_main
> > >    #19 main
> > > 
> > > Cancel migration early as before, but keep the main thread's reference
> > > until the end of qemu_cleanup() so device callbacks can report errors.
> > 
> > I recall once when I was looking at similar issues, I was trying to reset
> > current_migration to NULL using some singleton approach, but obviously that
> > didn't land (which I totally forgot which lands and which didn't..) so the
> > pointer is always non-null even if the object is freed..
> > 
> > What I was planning to do is to make all migration functions exported in
> > misc.h (available to non-migration code) to not crash even if s==NULL (for
> > case of vfio set file error, it'll just return immediately).
> > 
> > So indeed I don't think I have good alternatives, but still one nitpick
> > below,
> > 
> > > 
> > > Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
> > > ---
> > >   include/migration/misc.h |  1 +
> > >   migration/migration.c    | 11 ++++++++---
> > >   system/runstate.c        | 11 +++++++++--
> > >   3 files changed, 18 insertions(+), 5 deletions(-)
> > > 
> > > diff --git a/include/migration/misc.h b/include/migration/misc.h
> > > index 86cc7eefd66..bdca95963e5 100644
> > > --- a/include/migration/misc.h
> > > +++ b/include/migration/misc.h
> > > @@ -55,6 +55,7 @@ void qemu_loadvm_start_load_thread(MigrationLoadThread function,
> > >   /* migration/migration.c */
> > >   void migration_object_init(void);
> > >   void migration_shutdown(void);
> > > +void migration_object_finalize(void);
> > 
> > Shall we not call it "finalize"?  finalize should be imo reserved for cases
> > where it really finalize an object, here afaiu we still don't know if the
> > object will be alive (migration thread holding another one)?
> 
> Agree. Hmm.
> 
> migration_object_unref() ?

Sure, or _release? No strong feelings.

It's just that no matter which one we use, it'll be only cosmetic to
release a refcount at the end of main()..  which is a shame, imho. Said so,
no objection fixing the crash first; I assume keeping one unref is still
better than doing nothing..

-- 
Peter Xu

