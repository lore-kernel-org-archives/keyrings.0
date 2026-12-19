Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693446;
	b=AXr45Jfi7XwO5p6dcuSPk03GQcsprJPAQ3u7KYE2q1U8olye1iO+p/XZOtGa2U9pVvoz
	 98bX+/Xhtx5/MpP8JNko/hXQRUe1nbKFeGV/7avcaG7+T+DmYMLYE7UmQvtWBXaAxTOzN
	 EQODSxUtDOx5PTwkzKHj8C7Q1mndNkCMPiCzOIWAoUSyms+tewpXL74vEvZ0aN0xUQwef
	 1bsR0SUpKfD74k7CuX/lX8FSqI2koqjGJAcoirZMTyb5kcOfyg+GBp+MLDRaOqQqOKi/Q
	 AS7uEUe4AV9umvdOC9uZBSVnlzIG004M9JKrnyDFTGexvrg1MjtiYm2ZGMoF5pwWMSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uMtddINbR3+scIfSqJUQLOyk0YdiCbNIEkdI05p6BoU=;
	b=LBXd/FfCCLgDJq5Km0GSKp7zFSTjiTQ1MQmVoLjrYcnKpqiCfEAMsmpRNgXolPo1kXRx
	 bmgQjf+/DuzTXj5FTa/QoSS/GqHmVbe3mIfaA5AmmWyIzupw8qq6g66VwTqq2wl/qN14d
	 X3N55KDfO9x7s8Pp3HVDiY4ceWuD7oD5Rz170m6KMwrGswDlzNdQ6Liit8OrBY4U5iEAc
	 a94G4KMfJunsuo/eMZUOzRcK2k1nHTySDqq/woL6UI47z6unXisuBUgrbtOvEgwHhw4s5
	 F7HUjfdJXcawuZdgsMuM82yeIR+2r8Yv1O7uvdcLYDJcLqsLvp91wofeeh5cMJHMyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4KBMvky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520FE606A32F;
	Sat, 19 Dec 2026 15:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4KBMvky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F441F00AED;
	Sat, 19 Dec 2026 15:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693446;
	bh=uMtddINbR3+scIfSqJUQLOyk0YdiCbNIEkdI05p6BoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y4KBMvky9Msehy0tRY9pdEwJKdbcre/I+T853hGsbU7sfNyotWt6iHXuroEiveUqG
	 fbAovFDX0oQqxAbfcgGSnXWbVWwvDh4RfGRBZB3MzAseQui9EvAGB7qQXBHWeRWHlq
	 hWKDDibLnJzRI7NurvDNtFvxpbOG7j0gVbl6+wwWew1c+tVQpVeaHfB+N+LcLv4DLh
	 ZXnIR1hfWmVUnb5z54A0tuOskRUVrMFphD95XicWxLV1GYu5RyTF3EIlkAR1A8h01k
	 2DONzr2sHkmA9EBIUz8kcdqbcLLZ69d8+HQqvlnAKGu0AJ2FnPEiVYMSOzziSZWkhd
	 TL7NAuMxcDvJA==
Message-ID: <sashiko-outbox-279589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 14/15] selftests: test F_OFD_SEAL_BENEATH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-b4-ofd-seals-v3-14-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-14-93593b025d9b@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:17:24 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] fs: F_OFD_SEAL_BENEATH read-only mount bypass via non-directory
  file clone
- [Low] selftests/ofd_seals: seal() dissolves detached fsmount before
  assertions
- [Low] selftests/ofd_seals: missing /proc check in
  no_cwd_and_no_root_of_it()
- [Low] selftests/ofd_seals: FIXTURE_SETUP(beneath) leaks temp dir on
  failure
- [Low] selftests/ofd_seals: hand-rolled pass_fd() and wait_for() in
  beneath.c
- [Low] selftests/ofd_seals: unconditional RENAME_EXCHANGE check on /tmp
- [Low] selftests/ofd_seals: pre-loop time bound in storm_goes_on()
- [Low] selftests/ofd_seals: try_at() retries openat() on EAGAIN
--

commit 2f11a3d771082f6250ec79dd6f4eac10503101b4
Author: Josef Bacik <josef@bacik.io>

selftests: test F_OFD_SEAL_BENEATH

This commit adds a kselftest suite for F_OFD_SEAL_BENEATH verifying path
confinement, seal inheritance on opened directories, and restrictions on
mount and descriptor-to-path operations.

> diff --git a/tools/testing/selftests/ofd_seals/beneath.c b/tools/testing/=
selftests/ofd_seals/beneath.c
> new file mode 100644
> index 0000000000000..586be185977ca
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/beneath.c
> @@ -0,0 +1,1251 @@

[ ... ]

> +/* openat() and close again: 0, or the errno. */
> +static int try_at(int dfd, const char *path, int flags)
> +{
> +	int fd, tries =3D AGAIN;
> +
> +	do {
> +		fd =3D openat(dfd, path, flags | O_CLOEXEC);
> +	} while (fd < 0 && errno =3D=3D EAGAIN && --tries);
> +	if (fd < 0)
> +		return errno;
> +	close(fd);
> +	return 0;
> +}

[Severity: Low]
Should try_at() retry openat() on EAGAIN?  As the comment above notes,
F_OFD_SEAL_BENEATH lookups resolve racing ".." steps in dotdot_raced()
rather than returning EAGAIN, so this loop silently swallows up to 19
unexpected EAGAIN errors instead of failing the test.

[ ... ]

> +FIXTURE_SETUP(beneath)
> +{
> +	char p[160];
> +	int fd;
> +
> +	strcpy(self->top, "/tmp/ofd_beneath.XXXXXX");
> +	ASSERT_NE(NULL, mkdtemp(self->top));
> +	snprintf(self->root, sizeof(self->root), "%s/root", self->top);
> +	ASSERT_EQ(0, mkdir(self->root, 0755));

[ ... ]

> +	self->dirfd =3D open(self->root, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
> +	ASSERT_LE(0, self->dirfd);
> +}

[Severity: Low]
Does FIXTURE_SETUP(beneath) leak self->top in /tmp if any assertion
after mkdtemp() fails?  kselftest_harness.h skips FIXTURE_TEARDOWN when
setup fails, so the temporary directory tree is left behind on disk.

[ ... ]

> +/* The working directory and the root are paths, and a path carries no s=
eals. */
> +TEST_F(beneath, no_cwd_and_no_root_of_it)
> +{
> +	char p[64];
> +	pid_t pid;
> +	int status;
> +
> +	ASSERT_EQ(0, seal(self->dirfd, F_OFD_SEAL_BENEATH));
> +	snprintf(p, sizeof(p), "/proc/self/fd/%d", self->dirfd);
> +
> +	pid =3D fork();
> +	ASSERT_LE(0, pid);
> +	if (!pid) {
> +		if (fchdir(self->dirfd) !=3D -1 || errno !=3D EPERM)
> +			_exit(1);
> +		if (chdir(p) !=3D -1 || errno !=3D EXDEV)
> +			_exit(2);
> +		if (chroot(p) !=3D -1 || errno !=3D EXDEV)
> +			_exit(3);
> +#ifdef __NR_fchroot
> +		if (syscall(__NR_fchroot, self->dirfd, 0) !=3D -1 ||
> +		    (errno !=3D EPERM && errno !=3D ENOSYS))
> +			_exit(4);
> +#endif
> +		_exit(0);
> +	}

[Severity: Low]
Will no_cwd_and_no_root_of_it fail spuriously when /proc is unavailable?
Unlike proc_fd_link right above it, this test does not check for /proc
before calling chdir(p), so it gets ENOENT instead of EXDEV, fails the
test, and exits before reaching the fchroot() check.

[ ... ]

> +/* The mount does not change through a sealed directory. */
> +TEST_F(beneath, mount_setattr)
> +{
> +	struct mount_attr ro =3D { .attr_set =3D MOUNT_ATTR_RDONLY };
> +	struct mount_attr rw =3D { .attr_clr =3D MOUNT_ATTR_RDONLY };
> +	int mnt;

[Severity: High]
Can an unprivileged process bypass the read-only guarantee of a
detached fsmount() sealed with F_OFD_SEAL_BENEATH by cloning a
non-directory file inside it?

Because nd_inherit_seals() in fs/namei.c does not copy seals to
non-directory files, a recipient can open a regular file under the
sealed mount with O_PATH (getting f_seals =3D=3D 0), call
unshare(CLONE_NEWUSER | CLONE_NEWNS), and then run
open_tree(f, "", AT_EMPTY_PATH | OPEN_TREE_CLONE).  LOOKUP_UNSEALED
passes on the unsealed file fd, and fsmount() leaves
mnt->mnt_ns->seq_origin at 0, so check_anonymous_mnt() permits cloning
the mount across namespaces without setting MNT_LOCK_READONLY.

The caller can then clear MOUNT_ATTR_RDONLY on the cloned single-file
mount with mount_setattr() and reopen it for writing (or call fspick()
if the superblock belongs to its user namespace).  Both mount_setattr
and fspick here only test calls directly on the sealed root fd and do
not cover this path.

[ ... ]

> +	ASSERT_EQ(0, seal(mnt, F_OFD_SEAL_BENEATH));
> +	EXPECT_EQ(-1, syscall(__NR_mount_setattr, mnt, "", AT_EMPTY_PATH,
> +			      &rw, sizeof(rw)));
> +	EXPECT_EQ(EPERM, errno);
> +	EXPECT_EQ(-1, syscall(__NR_mount_setattr, mnt, ".", 0,
> +			      &rw, sizeof(rw)));
> +	EXPECT_EQ(EPERM, errno);
> +	EXPECT_EQ(-1, mkdirat(mnt, "b", 0755));
> +	EXPECT_EQ(EROFS, errno);
> +	close(mnt);
> +}
> +
> +/* Neither does the superblock, which fspick() gives to whoever may chan=
ge it. */
> +TEST_F(beneath, fspick)
> +{
> +	int mnt, fs;
> +
> +	mnt =3D detached_tmpfs();
> +	if (mnt < 0)
> +		SKIP(return, "may not mount here, or no new mount interface");
> +	fs =3D syscall(__NR_fspick, mnt, "", FSPICK_EMPTY_PATH | FSPICK_CLOEXEC=
);
> +	ASSERT_LE(0, fs);
> +	close(fs);
> +
> +	ASSERT_EQ(0, seal(mnt, F_OFD_SEAL_BENEATH));
> +	EXPECT_EQ(-1, syscall(__NR_fspick, mnt, "",
> +			      FSPICK_EMPTY_PATH | FSPICK_CLOEXEC));
> +	EXPECT_EQ(EPERM, errno);
> +	EXPECT_EQ(-1, syscall(__NR_fspick, mnt, ".", FSPICK_CLOEXEC));
> +	EXPECT_EQ(EPERM, errno);
> +	close(mnt);
> +}

[Severity: Low]
Does seal(mnt, F_OFD_SEAL_BENEATH) dissolve the detached tmpfs mount
before mount_setattr() and fspick() are tested?

Because tmpfs directories cannot be sealed in place, seal() falls back
to openat2(O_EMPTYPATH | O_PATH) and replaces mnt via dup3().  Closing
the original fsmount() file drops the only FMODE_NEED_UNMOUNT reference
and triggers dissolve_on_fput(), so the post-seal assertions run against
an unmounted vfsmount where do_mount_setattr() would already fail with
EINVAL and mkdirat() would still fail with EROFS.  Keeping a separate
reference to the original fsmount() fd open until after the assertions
would test a live detached mount.

[ ... ]

> +	/* A file that is no directory may cross, both ways. */
> +	EXPECT_EQ(0, renameat(AT_FDCWD, outside, fd, "inside"));
> +	EXPECT_EQ(0, renameat(fd, "inside", AT_FDCWD, outside));
> +	EXPECT_EQ(0, syscall(SYS_renameat2, fd, "file", AT_FDCWD, outside,
> +			     RENAME_EXCHANGE));

[Severity: Low]
Can this RENAME_EXCHANGE check fail falsely if /tmp is on a filesystem
that does not support it?  Unlike the directory-exchange cases above
that fail early with EXDEV, exchanging two regular files calls into the
filesystem's rename method, where filesystems like 9p and NFS return
EINVAL for non-zero renameat2 flags.

[ ... ]

> +/* The seal is on the open file: every descriptor for it is bound. */
> +TEST_F(beneath, every_holder)
> +{
> +	int sv[2], copy, got, status;
> +	pid_t pid;
> +
> +	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0, sv));
> +	ASSERT_EQ(0, seal(self->dirfd, F_OFD_SEAL_BENEATH));
> +	copy =3D dup(self->dirfd);
> +	ASSERT_LE(0, copy);
> +
> +	EXPECT_EQ(EXDEV, try_at(copy, "..", O_RDONLY));
> +	EXPECT_EQ(0, try_at(copy, "a", O_RDONLY));
> +
> +	pid =3D fork();
> +	ASSERT_LE(0, pid);
> +	if (!pid)
> +		_exit(try_at(self->dirfd, "..", O_RDONLY) =3D=3D EXDEV &&
> +		      !try_at(self->dirfd, "a", O_RDONLY) ? 0 : 1);
> +	ASSERT_EQ(pid, waitpid(pid, &status, 0));
> +	EXPECT_TRUE(WIFEXITED(status));
> +	EXPECT_EQ(0, WEXITSTATUS(status));
> +
> +	ASSERT_EQ(0, send_fd(sv[0], self->dirfd));
> +	got =3D recv_fd(sv[1]);
> +	ASSERT_LE(0, got);
> +	EXPECT_EQ(F_OFD_SEAL_BENEATH, seals_of(got));
> +	EXPECT_EQ(EXDEV, try_at(got, "..", O_RDONLY));
> +	close(got);
> +	close(sv[0]);
> +	close(sv[1]);
> +	close(copy);
> +}

[Severity: Low]
Could every_holder reuse pass_fd() from ofd_seals_test.h instead of
open-coding socketpair(), send_fd(), recv_fd(), and close() (and
keeping sv[2] open across fork())?  Similarly, this test,
no_cwd_and_no_root_of_it, fchdir_works_without_the_seal, and
execveat_stays_beneath open-code waitpid(), WIFEXITED(), and
WEXITSTATUS() checks that wait_for() in ofd_seals_test.h already
provides.

[ ... ]

> +static int storm_goes_on(int round, time_t began)
> +{
> +	return round < STORM_ROUNDS && seconds() - began <=3D STORM_SECONDS;
> +}

[Severity: Low]
Can storm_goes_on() return 0 on iteration 0 and cause a spurious
EXPECT_LT(0, round) failure?  Because seconds() truncates to whole
seconds, a scheduling delay of slightly over two seconds between
recording began and entering the loop in no_eagain_under_a_rename_storm
or a_storm_never_carries_a_walk_out skips the loop completely.  Allowing
round =3D=3D 0 or using a do-while loop guarantees at least one iteration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D14
